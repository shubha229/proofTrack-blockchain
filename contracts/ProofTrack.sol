// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title ProofTrack — Blockchain Anti-Counterfeit System
/// @notice Production-grade supply chain verification with role-based access
contract ProofTrack {

    // ─── Roles ───────────────────────────────────────────────────────────────
    enum Role { None, Manufacturer, Distributor, Retailer }

    // ─── Structs ──────────────────────────────────────────────────────────────
    struct Product {
        string  name;
        string  origin;
        string  category;
        address manufacturer;
        address currentOwner;
        uint256 timestamp;
        address[] history;
        Role[]    roleHistory;   // role of each address in history
        bool    exists;
    }

    struct TransferRecord {
        address from;
        address to;
        Role    fromRole;
        Role    toRole;
        uint256 timestamp;
    }

    // ─── State ────────────────────────────────────────────────────────────────
    address public admin;

    mapping(address => Role)    public roles;
    mapping(address => bool)    public approvedManufacturers;
    mapping(bytes32  => Product) private products;
    mapping(bytes32  => TransferRecord[]) public transferLog;

    // ─── Events ───────────────────────────────────────────────────────────────
    event ManufacturerApproved(address indexed manufacturer);
    event ManufacturerRevoked(address indexed manufacturer);
    event RoleAssigned(address indexed account, Role role);
    event ProductAdded(
        bytes32 indexed productHash,
        string  name,
        address indexed manufacturer,
        uint256 timestamp
    );
    event ProductTransferred(
        bytes32 indexed productHash,
        address indexed from,
        address indexed to,
        Role toRole,
        uint256 timestamp
    );

    // ─── Modifiers ────────────────────────────────────────────────────────────
    modifier onlyAdmin() {
        require(msg.sender == admin, "ProofTrack: caller is not admin");
        _;
    }

    modifier onlyApprovedManufacturer() {
        require(approvedManufacturers[msg.sender], "ProofTrack: not an approved manufacturer");
        _;
    }

    modifier productExists(bytes32 hash) {
        require(products[hash].exists, "ProofTrack: product not found");
        _;
    }

    modifier onlyCurrentOwner(bytes32 hash) {
        require(products[hash].currentOwner == msg.sender, "ProofTrack: caller is not current owner");
        _;
    }

    modifier validAddress(address addr) {
        require(addr != address(0), "ProofTrack: zero address");
        require(addr != msg.sender,  "ProofTrack: cannot transfer to self");
        _;
    }

    // ─── Constructor ──────────────────────────────────────────────────────────
    constructor() {
        admin = msg.sender;
    }

    // ─── Admin Functions ──────────────────────────────────────────────────────

    /// @notice Approve an address as a verified manufacturer
    function approveManufacturer(address _mfr) external onlyAdmin {
        require(_mfr != address(0), "ProofTrack: zero address");
        approvedManufacturers[_mfr] = true;
        roles[_mfr] = Role.Manufacturer;
        emit ManufacturerApproved(_mfr);
        emit RoleAssigned(_mfr, Role.Manufacturer);
    }

    /// @notice Revoke manufacturer status
    function revokeManufacturer(address _mfr) external onlyAdmin {
        approvedManufacturers[_mfr] = false;
        roles[_mfr] = Role.None;
        emit ManufacturerRevoked(_mfr);
    }

    /// @notice Assign a supply-chain role (Distributor / Retailer)
    function assignRole(address _account, Role _role) external onlyAdmin {
        require(_account != address(0), "ProofTrack: zero address");
        require(_role != Role.Manufacturer, "ProofTrack: use approveManufacturer");
        roles[_account] = _role;
        emit RoleAssigned(_account, _role);
    }

    // ─── Product Registration ─────────────────────────────────────────────────

    /// @notice Hash a product ID string to bytes32
    function hashId(string memory _id) public pure returns (bytes32) {
        return keccak256(abi.encodePacked(_id));
    }

    /// @notice Register a new product (manufacturer only)
    function addProduct(
        string memory _id,
        string memory _name,
        string memory _origin,
        string memory _category
    ) external onlyApprovedManufacturer {
        bytes32 h = hashId(_id);
        require(!products[h].exists, "ProofTrack: product already registered");

        Product storage p = products[h];
        p.name        = _name;
        p.origin      = _origin;
        p.category    = _category;
        p.manufacturer   = msg.sender;
        p.currentOwner   = msg.sender;
        p.timestamp      = block.timestamp;
        p.exists         = true;
        p.history.push(msg.sender);
        p.roleHistory.push(Role.Manufacturer);

        emit ProductAdded(h, _name, msg.sender, block.timestamp);
    }

    // ─── Transfer ─────────────────────────────────────────────────────────────

    /// @notice Transfer product along the supply chain
    /// @dev Enforces Manufacturer → Distributor → Retailer path
    function transferProduct(
        string memory _id,
        address _to
    )
        external
        productExists(hashId(_id))
        onlyCurrentOwner(hashId(_id))
        validAddress(_to)
    {
        bytes32 h       = hashId(_id);
        Role fromRole   = roles[msg.sender];
        Role toRole     = roles[_to];

        // Enforce valid supply chain path
        if (fromRole == Role.Manufacturer) {
            require(toRole == Role.Distributor, "ProofTrack: manufacturer must transfer to distributor");
        } else if (fromRole == Role.Distributor) {
            require(toRole == Role.Retailer, "ProofTrack: distributor must transfer to retailer");
        } else {
            revert("ProofTrack: retailer cannot transfer further");
        }

        Product storage p = products[h];
        p.currentOwner = _to;
        p.history.push(_to);
        p.roleHistory.push(toRole);

        transferLog[h].push(TransferRecord({
            from:      msg.sender,
            to:        _to,
            fromRole:  fromRole,
            toRole:    toRole,
            timestamp: block.timestamp
        }));

        emit ProductTransferred(h, msg.sender, _to, toRole, block.timestamp);
    }

    // ─── Queries ──────────────────────────────────────────────────────────────

    /// @notice Get full product details
    function getProduct(string memory _id)
        external
        view
        returns (
            string memory name,
            string memory origin,
            string memory category,
            address manufacturer,
            address currentOwner,
            uint256 timestamp,
            address[] memory history,
            uint8[]  memory roleHistory,
            bool     exists,
            bool     isAuthentic
        )
    {
        bytes32 h = hashId(_id);
        Product storage p = products[h];

        // Convert Role[] to uint8[] for ABI compatibility
        uint8[] memory rh = new uint8[](p.roleHistory.length);
        for (uint i = 0; i < p.roleHistory.length; i++) {
            rh[i] = uint8(p.roleHistory[i]);
        }

        bool authentic = p.exists && approvedManufacturers[p.manufacturer];

        return (
            p.name,
            p.origin,
            p.category,
            p.manufacturer,
            p.currentOwner,
            p.timestamp,
            p.history,
            rh,
            p.exists,
            authentic
        );
    }

    /// @notice Get the full transfer log for a product
    function getTransferLog(string memory _id)
        external
        view
        returns (TransferRecord[] memory)
    {
        return transferLog[hashId(_id)];
    }

    /// @notice Check role of any address
    function getRole(address _account) external view returns (Role) {
        return roles[_account];
    }

    /// @notice Check if a product ID is already registered
    function isRegistered(string memory _id) external view returns (bool) {
        return products[hashId(_id)].exists;
    }
}

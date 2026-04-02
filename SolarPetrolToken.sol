// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title SolarPetrolToken (SPT)
 * @notice DEMONSTRATION ONLY - Educational prototype of an energy-linked token
 * @dev This is NOT a real cryptocurrency and should NOT be used in production
 *
 * DISCLAIMER: This token is a conceptual prototype. Creating and selling
 * cryptocurrencies involves complex legal, regulatory, and technical requirements.
 * This code does not constitute financial advice or a real trading instrument.
 */

interface IERC20 {
    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed owner, address indexed spender, uint256 value);

    function totalSupply() external view returns (uint256);
    function balanceOf(address account) external view returns (uint256);
    function transfer(address to, uint256 amount) external returns (bool);
    function allowance(address owner, address spender) external view returns (uint256);
    function approve(address spender, uint256 amount) external returns (bool);
    function transferFrom(address from, address to, uint256 amount) external returns (bool);
}

contract SolarPetrolToken is IERC20 {
    string public constant name = "SolarPetrol Token";
    string public constant symbol = "SPT";
    uint8 public constant decimals = 18;

    // Fixed supply: 100 million tokens
    uint256 private constant TOTAL_SUPPLY = 100_000_000 * 10**18;

    mapping(address => uint256) private _balances;
    mapping(address => mapping(address => uint256)) private _allowances;

    address public owner;

    // Energy metrics (conceptual - would need oracles in production)
    struct EnergyMetrics {
        uint256 solarEnergyIndex;      // Represents solar energy market data
        uint256 petroleumPriceIndex;   // Represents oil price data
        uint256 lastUpdate;
    }

    EnergyMetrics public energyMetrics;

    event OwnershipTransferred(address indexed previousOwner, address indexed newOwner);
    event EnergyMetricsUpdated(uint256 solarIndex, uint256 petroleumIndex);

    modifier onlyOwner() {
        require(msg.sender == owner, "Not authorized");
        _;
    }

    constructor(address initialOwner) {
        require(initialOwner != address(0), "Invalid owner address");
        owner = initialOwner;

        // Mint all tokens to the initial owner
        _balances[initialOwner] = TOTAL_SUPPLY;

        // Initialize energy metrics (placeholder values)
        energyMetrics = EnergyMetrics({
            solarEnergyIndex: 1000,
            petroleumPriceIndex: 8000, // Represents $80/barrel
            lastUpdate: block.timestamp
        });

        emit Transfer(address(0), initialOwner, TOTAL_SUPPLY);
    }

    function totalSupply() external pure override returns (uint256) {
        return TOTAL_SUPPLY;
    }

    function balanceOf(address account) external view override returns (uint256) {
        return _balances[account];
    }

    function transfer(address to, uint256 amount) external override returns (bool) {
        _transfer(msg.sender, to, amount);
        return true;
    }

    function allowance(address tokenOwner, address spender) external view override returns (uint256) {
        return _allowances[tokenOwner][spender];
    }

    function approve(address spender, uint256 amount) external override returns (bool) {
        _approve(msg.sender, spender, amount);
        return true;
    }

    function transferFrom(address from, address to, uint256 amount) external override returns (bool) {
        uint256 currentAllowance = _allowances[from][msg.sender];
        require(currentAllowance >= amount, "Insufficient allowance");

        unchecked {
            _approve(from, msg.sender, currentAllowance - amount);
        }

        _transfer(from, to, amount);
        return true;
    }

    function _transfer(address from, address to, uint256 amount) internal {
        require(from != address(0), "Transfer from zero address");
        require(to != address(0), "Transfer to zero address");
        require(_balances[from] >= amount, "Insufficient balance");

        unchecked {
            _balances[from] -= amount;
            _balances[to] += amount;
        }

        emit Transfer(from, to, amount);
    }

    function _approve(address tokenOwner, address spender, uint256 amount) internal {
        require(tokenOwner != address(0), "Approve from zero address");
        require(spender != address(0), "Approve to zero address");

        _allowances[tokenOwner][spender] = amount;
        emit Approval(tokenOwner, spender, amount);
    }

    /**
     * @notice Update energy metrics (in production, this would use Chainlink oracles)
     * @dev This is a simplified version for demonstration
     */
    function updateEnergyMetrics(uint256 solarIndex, uint256 petroleumIndex) external onlyOwner {
        energyMetrics.solarEnergyIndex = solarIndex;
        energyMetrics.petroleumPriceIndex = petroleumIndex;
        energyMetrics.lastUpdate = block.timestamp;

        emit EnergyMetricsUpdated(solarIndex, petroleumIndex);
    }

    /**
     * @notice Calculate theoretical token value based on energy metrics
     * @dev This is purely conceptual - real pricing would be market-driven
     */
    function calculateTheoreticalValue() external view returns (uint256) {
        // Conceptual formula: blend solar and petroleum indices
        // In reality, market forces determine price, not formulas
        uint256 blendedIndex = (energyMetrics.solarEnergyIndex + energyMetrics.petroleumPriceIndex) / 2;
        return blendedIndex;
    }

    /**
     * @notice Transfer ownership
     */
    function transferOwnership(address newOwner) external onlyOwner {
        require(newOwner != address(0), "Invalid new owner");
        address oldOwner = owner;
        owner = newOwner;
        emit OwnershipTransferred(oldOwner, newOwner);
    }

    /**
     * @notice Burn tokens (reduce supply)
     */
    function burn(uint256 amount) external {
        require(_balances[msg.sender] >= amount, "Insufficient balance");

        unchecked {
            _balances[msg.sender] -= amount;
        }

        emit Transfer(msg.sender, address(0), amount);
    }
}

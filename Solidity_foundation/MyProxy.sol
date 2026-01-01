// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol";
import "@openzeppelin/contracts/proxy/transparent/TransparentUpgradeableProxy.sol";
import "@openzeppelin/contracts/proxy/transparent/ProxyAdmin.sol";

contract CounterV1 is Initializable {
    uint256 public number;

    function initialize(uint256 x) public initializer {
        number = x;
    }

    function inc() external {
        number += 1;
    }
}

pragma solidity ^0.8.20;

contract DeployCounterProxy {
    event Deployed(address proxy);
    function deploy(address implementation) external returns (address) {
        // 1. 创建 ProxyAdmin
        ProxyAdmin admin = new ProxyAdmin(msg.sender);

        // 2. 初始化数据（delegatecall 到 implementation）
        bytes memory initData =
            abi.encodeWithSignature("initialize(uint256)", 100);

        // 3. 创建 Proxy（EIP-1967）
        TransparentUpgradeableProxy proxy =
            new TransparentUpgradeableProxy(
                implementation,
                address(admin),
                initData
            );
        emit Deployed(address(proxy));    
        return address(proxy);
    }
}
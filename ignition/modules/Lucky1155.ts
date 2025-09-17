import { buildModule } from "@nomicfoundation/hardhat-ignition/modules";

export default buildModule("Lucky1155Module", (m) => {
  const deployer = m.getAccount(0);
  const lucky1155 = m.contract("Lucky1155", [deployer]);

  m.staticCall(lucky1155, "owner", []);

  return { lucky1155 };
});

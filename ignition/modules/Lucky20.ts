import { buildModule } from "@nomicfoundation/hardhat-ignition/modules";

export default buildModule("Lucky20Module", (m) => {
  const deployer = m.getAccount(0);
  const lucky20 = m.contract("Lucky20", [deployer]);

  m.staticCall(lucky20, "name", []);
  m.staticCall(lucky20, "owner", []);

  return { lucky20 };
});

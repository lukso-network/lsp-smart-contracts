import { buildModule } from '@nomicfoundation/hardhat-ignition/modules';

const LSP23LinkedContractsFactoryV2Module = buildModule('LSP23LinkedContractsFactoryV2', (m) => {
  const lsp23FactoryV2 = m.contract('LSP23LinkedContractsFactoryV2', [], {
    from: m.getAccount(0),
  });

  return { lsp23FactoryV2 };
});

export default LSP23LinkedContractsFactoryV2Module;

-- Grounded in mythrilx-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def mythrilx_kitUnitCostWei : Nat := 100000
def mythrilx_kitMaxCap : Nat := 10000
def mythrilx_kitDecimals : Nat := 18
inductive MythrilxKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

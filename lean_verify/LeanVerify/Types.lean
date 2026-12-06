-- Grounded in retrieve-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def retrieve_kitUnitCostWei : Nat := 100000
def retrieve_kitMaxCap : Nat := 10000
def retrieve_kitDecimals : Nat := 18
inductive RetrieveKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

-module(bank_account).

-export([balance/1, charge/2, close/1, create/0, deposit/2, withdraw/2]).

balance(Pid) ->
    Pid ! {balance, self()},
    receive N -> N end.

charge(Pid, Amount) ->
    Pid ! {charge, self(), Amount},
    receive N -> N end.

close(Pid) ->
    Pid ! {close, self()},
    receive N -> N end.

create() -> spawn(fun () -> account(true, 0) end).

deposit(Pid, Amount) -> Pid ! {deposit, Amount}.

withdraw(Pid, Amount) ->
    Pid ! {withdraw, self(), Amount},
    receive N -> N end.

account(Open, Balance) ->
    receive 
        {balance, ReqId} ->
            case Open of
                true -> ReqId ! Balance;
                false -> ReqId ! {error, account_closed}
            end;
        {deposit, Amount} ->
            Diff = if
                Amount < 0 -> Balance;
                true -> Balance + Amount
            end,
            account(Open, Diff);
        {close, ReqId} ->
            ReqId ! Balance,
            account(false, Balance);
        {withdraw, ReqId, Amount} ->
            Diff = if
                Amount < 0 -> Balance;
                Balance >= Amount -> Balance - Amount;
                true -> 0
            end,
            ReqId ! Balance - Diff,
            account(Open, Diff);
        {charge, ReqId, Amount} ->
            Diff = if
                Amount > Balance orelse Amount < 0 -> Balance;
                true -> Balance - Amount
            end,
            ReqId ! Balance - Diff,
            account(Open, Diff)
    end.

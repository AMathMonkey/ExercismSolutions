-module(all_your_base).

-export([rebase/3]).

to_decimal(Digits, InBase) when InBase =< 1 -> error;
to_decimal(Digits, InBase) -> to_decimal(lists:reverse(Digits), 0, 1, InBase).

to_decimal([], Value, _Place, _InBase) -> Value;
to_decimal([Digit | _Rest], _Value, _Place, InBase) when Digit < 0 orelse Digit >= InBase -> error;
to_decimal([Digit | Rest], Value, Place, InBase) -> 
    to_decimal(Rest, Value + Digit * Place, Place * InBase, InBase).

max_place(OutBase, Value) -> max_place(OutBase, Value, 1).

max_place(OutBase, Value, Place) when Place > Value -> Place div OutBase;
max_place(OutBase, Value, Place) -> max_place(OutBase, Value, Place * OutBase).

to_base(Value, MaxPlace, OutBase) -> to_base(Value, MaxPlace, OutBase, []).

to_base(_Value, Place, _OutBase, Digits) when Place == 0 -> lists:reverse(Digits);
to_base(Value, Place, OutBase, Digits) -> 
    to_base(Value rem Place, Place div OutBase, OutBase, [Value div Place | Digits]).

rebase(_Digits, InBase, _OutBase) when InBase =< 1 -> {error, "input base must be >= 2"};
rebase(_Digits, _InBase, OutBase) when OutBase =< 1 -> {error, "output base must be >= 2"};
rebase(Digits, InBase, OutBase) -> 
    case to_decimal(Digits, InBase) of
        error -> {error, "all digits must satisfy 0 <= d < input base"};
        Value -> {ok, 
            case to_base(Value, max_place(OutBase, Value), OutBase) of
                [] -> [0];
                X -> X
            end
        }
    end.

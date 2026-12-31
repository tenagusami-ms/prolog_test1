%!  natural_number.pl の add/3 を呼び出す例。
%
%   実行:  swipl -g main -t halt main.pl

:- module(main, [main/0]).
:- use_module(natural_number).

%!  main is det.
%
%   エントリポイント。足し算・引き算・和の分解を、同じ add/3 で行う。

main :-
    natural_number(0),
    natural_number(s(0)),
    natural_number(s(s(0))),

    less_than_or_equal_to(0, s(0)),
    less_than_or_equal_to(s(0), s(s(0))),
    less_than_or_equal_to(0, s(s(0))),

    plus(s(s(0)), s(0), Z),
    format("2 + 1 = Z: Z = ~w~n", [Z]),
    plus(s(0), Y, s(s(s(0)))),
    format("1 + Y = 3: Y = ~w~n", [Y]),
    format("A + B = 2:~n"),
    forall(plus(A, B, s(s(0))),
           format("  A = ~w, B = ~w~n", [A, B])),

    times(s(s(0)), s(0), Z2),
    format("2 * 1 = Z: Z = ~w~n", [Z2]),
    times(s(0), Y2, s(s(s(0)))),
    format("1 * Y = 3: Y = ~w~n", [Y2]),
    format("A * B = 2:~n"),
    forall((less_than_or_equal_to(A2, s(s(0))), times(A2, B2, s(s(0)))),
        format("  A = ~w, B = ~w~n", [A2, B2])),

    exp(s(s(0)), 0, 0),
    format("0 ^ 2 = 0:~n"),
    exp(s(0), s(s(0)), Z3),
    format("2 ^ 1 = Z: Z = ~w~n", [Z3]),
    exp(Y3, s(s(0)), s(s(s(s(0))))),
    format("2 ^ Y = 4: Y = ~w~n", [Y3]),
    format("A ^ B = 4:~n"),
    forall((less_than_or_equal_to(A3, s(s(s(0)))),
            less_than_or_equal_to(B3, s(s(s(s(0))))),
            exp(A3, B3, s(s(s(s(0)))))),
        format("  A = ~w, B = ~w~n", [B3, A3])),

    factorial(s(s(0)), Z4),
    format("2! = Z: Z = ~w~n", [Z4]),
    factorial(Y4, s(s(s(s(s(s(0))))))),
    format("Y! = 6: Y = ~w~n", [Y4]),

    min(s(s(0)), s(s(s(0))), Min),
    format("min(2, 3) = Min: Min = ~w~n", [Min]),
    min(s(s(s(0))), s(s(0)), Min2),
    format("min(3, 2) = Min: Min = ~w~n", [Min2]).

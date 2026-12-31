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
           format("  A = ~w, B = ~w~n", [A, B])).

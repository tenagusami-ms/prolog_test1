%!  natural_number.pl の add/3 を呼び出す例。
%
%   実行:  swipl -g main -t halt main.pl

:- module(main, [main/0]).
:- use_module(natural_number).
:- use_module(list).

%!  main is det.
%
%   エントリポイント。足し算・引き算・和の分解を、同じ add/3 で行う。

main :-
    %sec_3_1_number,
    sec_3_2_list,
    format("all predicates are true. execution finished normally.~n").


sec_3_1_number :-
    natural_number(0),
    natural_number(s(0)),
    natural_number(s(s(0))),

    less_than_or_equal_to(0, s(0)),
    less_than_or_equal_to(s(0), s(s(0))),
    less_than_or_equal_to(0, s(s(0))),
    less_than(0, s(0)),
    less_than(s(0), s(s(0))),
    less_than(0, s(s(0))),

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
    format("min(3, 2) = Min: Min = ~w~n", [Min2]),

    mod(s(s(0)), s(s(0)), Z5),
    format("2 mod 2 = Z: Z = ~w~n", [Z5]),
    mod(s(s(s(0))), s(s(0)), Z6),
    format("3 mod 2 = Z: Z = ~w~n", [Z6]),
    (less_than_or_equal_to(Y5, s(s(s(0)))), mod(s(s(s(0))), Y5, s(0))),
    format("3 mod Y = 1: Y = ~w~n", [Y5]),

    mod2(s(s(0)), s(s(0)), Z7),
    format("2 mod 2 = Z: Z = ~w~n", [Z7]),
    mod2(s(s(s(0))), s(s(0)), Z8),
    format("3 mod 2 = Z: Z = ~w~n", [Z8]),
    (less_than_or_equal_to(Y6, s(s(s(0)))), mod2(s(s(s(0))), Y6, s(0))),
    format("3 mod Y = 1: Y = ~w~n", [Y6]),

    gcd(s(s(0)), s(s(s(0))), G),
    format("gcd(2, 3) = G: G = ~w~n", [G]),

    \+even(s(0)),
    even(0),
    even(s(s(0))),
    odd(s(0)),
    odd(s(s(s(0)))),
    fib(0, F0),
    format("fib(0) = F: F = ~w~n", [F0]),
    fib(s(0), F1),
    format("fib(1) = F: F = ~w~n", [F1]),
    fib(s(s(0)), F2),
    format("fib(2) = F: F = ~w~n", [F2]),
    fib(s(s(s(0))), F3),
    format("fib(3) = F: F = ~w~n", [F3]),
    fib(s(s(s(s(0)))), F4),
    format("fib(4) = F: F = ~w~n", [F4]),
    fib(s(s(s(s(s(0))))), F5),
    format("fib(5) = F: F = ~w~n", [F5]),
    fib(N, s(s(0))),
    format("fib(N) = 2: N = ~w~n", [N]),

    quotient(s(s(s(0))), s(s(0)), Q),
    format("3 // 2 = Q: Q = ~w~n", [Q]),
    quotient(s(s(s(s(0)))), s(s(0)), Q2),
    format("4 // 2 = Q: Q = ~w~n", [Q2]),
    quotient(s(0), s(s(0)), Q3),
    format("1 // 2 = Q: Q = ~w~n", [Q3]).


sec_3_2_list :-
    % Section 3.2
    list([]),
    list([s(0), s(s(0))]),
    list([a, b, c]),
    member(a, [a, b, c]),
    member(b, [a, b, c]),
    adjacent(a, b, [a, b, c]),
    adjacent(b, c, [a, b, c]),
    last(c, [a, b, c]),
    reverse([a, b, c], [c, b, a]),
    len([], 0),
    len([a, b, c], s(s(s(0)))),

    % Exercises for section 3.2
    subsequence([a, b], [a, b, c]),
    subsequence([b, c], [a, b, c]),
    subsequence([], [a, b, c]),
    double([a, b, c], [a, a, b, b, c, c]),
    summation([], 0),
    summation([s(0), s(s(0))], s(s(s(0)))),
    summation2([], 0),
    summation2([s(0), s(s(0))], s(s(s(0)))),

    % Section 3.3
    delete([a, b, c], b, [a, c]),
    delete([a, b, c], a, [b, c]),
    delete([a, b, c], c, [a, b]),
    delete([a, b, c, b], b, [a, c]),
    select(a, [a, b, c], [b, c]),
    select(b, [a, b, c], [a, c]),
    select(c, [a, b, c], [a, b]),
    select(b, [a, b, c, b], [a, c, b]),
    permutation_sort([s(s(s(s(s(0))))), 0, s(s(0)), s(s(s(0))), s(0)],
                    [0, s(0), s(s(0)), s(s(s(0))), s(s(s(s(s(0)))))]),
    insertion_sort([s(s(s(s(s(0))))), 0, s(s(0)), s(s(s(0))), s(0)],
                   [0, s(0), s(s(0)), s(s(s(0))), s(s(s(s(s(0)))))]),
    quick_sort([s(s(s(s(s(0))))), 0, s(s(0)), s(s(s(0))), s(0)],
               [0, s(0), s(s(0)), s(s(s(0))), s(s(s(s(s(0)))))]),
    substitute(a, x, [a, b, c, d], [x, b, c, d]),
    substitute(a, x, [a, b, a, c], [x, b, x, c]),
    \+ substitute(a, x, [a, b, a, c], [a, b, x, c]),
    \+ substitute(a, x, [a, b], [x, z]),

    even_permutation([a, b, c, d], [a, b, c, d]),
    even_permutation([a,b,c], [c, a, b]),
    \+ even_permutation([b, a, c, d], [a, b, c, d]),
    odd_permutation([a, b, c], [b, a, c]),
    odd_permutation([b, a, c, d], [a, b, c, d]),

    merge_sort([s(s(s(0))), s(0), s(s(0))], [s(0), s(s(0)), s(s(s(0)))]),
    merge_sort([s(s(s(s(s(0))))), 0, s(s(0)), s(s(s(0))), s(0)],
                [0, s(0), s(s(0)), s(s(s(0))), s(s(s(s(s(0)))))]).

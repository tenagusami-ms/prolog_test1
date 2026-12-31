%!  後者関数sで表した自然数（0, s(0), s(s(0)), ...）のモジュール。

:- module(natural_number,
    [exp/3, factorial/2,
    less_than_or_equal_to/2, min/3,
    natural_number/1, plus/3, times/3]).


natural_number(0).
natural_number(s(X)) :- natural_number(X).

less_than_or_equal_to(0, X) :- natural_number(X).
less_than_or_equal_to(s(X), s(Y)) :- less_than_or_equal_to(X, Y).



%!  plus(?X, ?Y, ?Z) is nondet.
%
%   X + Y = Z が成り立つ。

plus(0, Y, Y).
plus(s(X), Y, s(Z)) :- plus(X, Y, Z).

times(0, _, 0).
times(s(X), Y, Z) :- times(X, Y, XY), plus(XY, Y, Z).


exp(_, 0, 0).
exp(0, _, s(0)).
exp(s(N), X, Y) :- exp(N, X, EXP_X), times(EXP_X, X, Y).


factorial(0, s(0)).
factorial(s(X), Y) :- factorial(X, Z), times(Z, s(X), Y).

min(N1, N2, N1) :- less_than_or_equal_to(N1, N2).
min(N1, N2, N2) :- less_than_or_equal_to(N2, N1).

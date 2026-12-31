%!  後者関数sで表した自然数（0, s(0), s(s(0)), ...）のモジュール。

:- module(natural_number, [plus/3, less_than_or_equal_to/2, natural_number/1]).


natural_number(0).
natural_number(s(X)) :- natural_number(X).

less_than_or_equal_to(0, X) :- natural_number(X).
less_than_or_equal_to(s(X), s(Y)) :- less_than_or_equal_to(X, Y).



%!  plus(?X, ?Y, ?Z) is nondet.
%
%   X + Y = Z が成り立つ。

plus(0, Y, Y).
plus(s(X), Y, s(Z)) :- plus(X, Y, Z).

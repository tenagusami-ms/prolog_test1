%!  後者関数sで表した自然数（0, s(0), s(s(0)), ...）のモジュール。

:- module(natural_number, [add/3]).

%!  add(?X, ?Y, ?Z) is nondet.
%
%   X + Y = Z が成り立つ。

add(0, Y, Y).
add(s(X), Y, s(Z)) :- add(X, Y, Z).

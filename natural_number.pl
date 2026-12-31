%!  後者関数sで表した自然数（0, s(0), s(s(0)), ...）のモジュール。

:- module(natural_number,
    [even/1, exp/3, factorial/2, fib/2, gcd/3,
    less_than/2, less_than_or_equal_to/2, min/3, mod/3, mod2/3,
    natural_number/1, odd/1, plus/3, quotient/3, times/3]).


natural_number(0).
natural_number(s(X)) :- natural_number(X).

less_than_or_equal_to(0, X) :- natural_number(X).
less_than_or_equal_to(s(X), s(Y)) :- less_than_or_equal_to(X, Y).


less_than(X, Y) :- less_than_or_equal_to(X, Y), not(X = Y).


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

mod(X, MODULUS, Z) :- less_than(X, MODULUS), Z = X.
mod(X, MODULUS, Z) :-
    less_than(0, MODULUS),
    plus(XX, MODULUS, X),
    mod(XX, MODULUS, Z),
    less_than(Z, MODULUS).

%mod2(X, MODULUS, Z) :- less_than(X, MODULUS), Z = X.
mod2(X, MODULUS, Z) :-
    less_than(0, MODULUS),
    plus(Z, Q_MODULUS, X),
    less_than_or_equal_to(Q, Q_MODULUS),
    times(MODULUS, Q, Q_MODULUS),
    less_than(Z, MODULUS).

gcd(X, 0, X).
gcd(0, s(X), s(X)).
gcd(X, Y, G) :-
    less_than(0, X),
    less_than(0, Y),
    mod(X, Y, REMAINDER),
    gcd(Y, REMAINDER, G).


% exercise for section 3.1
even(0).
even(s(s(X))) :- even(X).

odd(s(0)).
odd(s(s(X))) :- odd(X).

fib(0, 0).
fib(s(0), s(0)).
fib(s(s(N)), F) :-
    fib(s(N), F1),
    fib(N, F2),
    plus(F1, F2, F).



%quotient(X, s(0), X).
quotient(X, Y, 0) :-
    less_than(0, Y),
    less_than(X, Y).
quotient(X, Y, s(Q)) :-
    less_than(0, Y),
    plus(XX, Y, X),
    quotient(XX, Y, Q).



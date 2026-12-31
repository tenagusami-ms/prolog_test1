:- module(list, [list/1, member/2]).

list([]).
list([_ | Xs]) :- list(Xs).


member(X, [X | _]).
member(X, [_ | Xs]) :- member(X, Xs).

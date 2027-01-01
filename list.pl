:- module(list, [
    adjacent/3, append/3, double/2, len/2, list/1, last/2, reverse/2,
    sublist/2, subsequence/2, summation/2, summation2/2]).
:- use_module(natural_number).

list([]).
list([_ | Xs]) :- list(Xs).


member(X, [X | _]).
member(X, [_ | Xs]) :- member(X, Xs).

prefix([], _).
prefix([X | Xs], [X | Ys]) :- prefix(Xs, Ys).

suffix(Xs, Xs).
suffix(Xs, [_ | Ys]) :- suffix(Xs, Ys).

% Program 3.15
append([], Xs, Xs).
append([X|Xs], Ys, [X|Zs]) :- append(Xs, Ys, Zs).

sublist(Xs, Ys) :- prefix(Ps, Ys), suffix(Xs, Ps).  % Program 3.14a
%sublist(Xs, Ys) :- prefix(Xs, Ss), suffix(Ss, Ys).  % Program 3.14b
%sublist(Xs, Ys) :- prefix(Xs, Ys).  % Program 3.14c
%sublist(Xs, [_|Ys]) :- sublist(Xs, Ys).  % Program 3.14c
%sublist(Xs, AsXsBs) :- append(_, XsBs, AsXsBs), append(Xs, Bs, XsBs).  % Program 3.14d
%sublist(Xs, AsXsBs) :- append(AsXs, _, AsXsBs), append(As, Xs, AsXs).  % Program 3.14e


%adjacent(X, Y, Zs) :- append(_As, [X, Y | _Ys], Zs).
%last(X, Xs) :- append(_, [X], Xs).


% program 3.16a
%reverse([], []).
%reverse([X | Xs], Zs) :- reverse(Xs, Ys), append(Ys, [X], Zs).
%program 3.16b
reverse(Xs, Ys) :- reverse(Xs, [], Ys).
reverse([X|Xs], Accumulated, Ys) :- reverse(Xs, [X|Accumulated], Ys).
reverse([], Accumulated, Accumulated).

% Program 3.17: length of a list
% 組み込みのlengthが保護された述語なので、len/2 を定義して使用する。
len([], 0).
len([_|Xs], s(N)) :- len(Xs, N).


% Exercises for section 3.2
% (i)
subsequence([X|Xs], [X|Ys]) :- subsequence(Xs, Ys).
subsequence([X|Xs], [_|Ys]) :- subsequence([X|Xs], Ys).
subsequence([], _).

%(ii)
adjacent(X, Y, [X, Y|_]).
adjacent(X, Y, [_|Zs]) :- adjacent(X, Y, Zs).
last(X, [X]).
last(X, [_|Xs]) :- last(X, Xs).

% (iii)
double([], []).
double([X|Xs], [X,X|Ys]) :- double(Xs, Ys).

% (v)
summation([], 0).
summation([N|Ns], Sum) :- summation(Ns, Sum1), plus(Sum1, N, Sum).

% plus/3 を使わない版
summation2([], 0).
summation2([0|Ns], Sum) :- summation2(Ns, Sum).
summation2([s(N)|Ns], s(Sum)) :- summation2([N|Ns], Sum).

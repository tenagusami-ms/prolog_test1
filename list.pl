:- module(list, [
    adjacent/3, append/3, delete/3, double/2,
    even_permutation/2,
    insertion_sort/2,
    len/2, list/1, last/2, merge_sort/2, odd_permutation/2,
    permutation_sort/2, quick_sort/2, reverse/2,
    select/3, sublist/2, subsequence/2, substitute/4,
    summation/2, summation2/2]).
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


% Program 3.18
delete([X|Xs], X, Ys) :-delete(Xs, X, Ys).
delete([X|Xs], Z, [X|Ys]) :- X \= Z, delete(Xs, Z, Ys).
delete([], _, []).

% Program 3.19: select an element from a list
select(X, [X|Xs], Xs).
select(X, [Y|Ys], [Y|Zs]) :- select(X, Ys, Zs).

% Program 3.20: permutation  sort
permutation_sort(Xs, Ys) :-
    permutation(Xs, Ys),
    ordered(Ys).
permutation(Xs, [Z|Zs]) :-
    select(Z, Xs, Xs_selected),
    permutation(Xs_selected, Zs).
permutation([], []).

ordered([]).
ordered([_]).
ordered([X,Y|Xs]) :-
    less_than_or_equal_to(X,Y),
    ordered([Y|Xs]).

%Program 3.21: insertion sort
insertion_sort([X|Xs], Ys) :- insertion_sort(Xs, Zs), insert(X, Zs, Ys).
insertion_sort([], []).

insert(X, [], [X]).
insert(X, [Y|Ys], [Y|Zs]) :- less_than(Y, X), insert(X, Ys, Zs).
insert(X, [Y|Ys], [X,Y|Ys]) :- less_than_or_equal_to(X, Y).


% Program 3.22: quick sort
quick_sort([X|Xs], Ys) :-
    partition(Xs, X, Littles, Bigs),
    quick_sort(Littles, SortedLittles),
    quick_sort(Bigs, SortedBigs),
    append(SortedLittles, [X|SortedBigs], Ys).
quick_sort([], []).

partition([], _, [], []).
partition([X|Xs], Y, [X|Ls], Bs) :-
    less_than_or_equal_to(X, Y),
    partition(Xs, Y, Ls, Bs).
partition([X|Xs], Y, Ls, [X|Bs]) :-
    less_than(Y, X),
    partition(Xs, Y, Ls, Bs).


% Exercises for Section 3.3
% (i): substitute
substitute(X, Y, [X|L1], [Y|L2]) :- substitute(X, Y, L1, L2).
substitute(X, Y, [Z|L1], [Z|L2]) :- Z \= X, substitute(X, Y, L1, L2).
substitute(_, _, [], []).

% (iii): no doubles
no_doubles([X|L1], [X|L2]) :-  no_doubles(L1, L2), \+ member(X, L2).
no_doubles([X|L1], L2) :- no_doubles(L1, L2), member(X, L2).
no_doubles([], []).

% (iv): even and odd permutations
even_permutation([], []).
even_permutation([Z|Zs], List) :- select_even(Z, List, Rest), even_permutation(Zs, Rest).
even_permutation([Z|Zs], List) :- select_odd(Z, List, Rest), odd_permutation(Zs, Rest).

odd_permutation([Z|Zs], List) :- select_even(Z, List, Rest), odd_permutation(Zs, Rest).
odd_permutation([Z|Zs], List) :- select_odd(Z, List, Rest), even_permutation(Zs, Rest).

% 前に偶数個 / 奇数個の要素がある X を取り出す
select_even(X, [X|Xs], Xs).
select_even(X, [Y|Ys], [Y|Zs]) :- select_odd(X, Ys, Zs).
select_odd(X, [Y|Ys], [Y|Zs]) :- select_even(X, Ys, Zs).

% (v) merge sort
merge_sort([], []).
merge_sort([X], [X]).
merge_sort([X1, X2|Xs], Sorted) :-
    split([X1, X2|Xs], S1s, S2s),
    merge_sort(S1s, S1s_sorted),
    merge_sort(S2s, S2s_sorted),
    merge(S1s_sorted, S2s_sorted, Sorted).

merge([X|Xs], [Y|Ys], [X|Previous]) :-
    less_than(X, Y),
    merge(Xs, [Y|Ys], Previous).
merge([X|Xs], [Y|Ys], [Y|Previous]) :-
    less_than_or_equal_to(Y, X),
    merge([X|Xs], Ys, Previous).
merge([X|Xs], [], [X|Xs]).
merge([], [Y|Ys], [Y|Ys]).
merge([], [], []).

split([], [], []).
split([X], [X], []).
split([X, Y|XYs], [X|Xs], [Y|Ys]) :- split(XYs, Xs, Ys).


% (vi) kth largest element

%!  お試し用のモジュール。
%
%   実行:  swipl -g main -t halt hello.pl

:- module(hello, [hello/1, main/0]).

%!  hello(-Who:string) is det.
%
%   あいさつの相手。

hello("world").

%!  main is det.
%
%   エントリポイント。

main :-
    hello(Who),
    format("Hello, ~w!~n", [Who]).

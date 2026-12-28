%!  hello.pl のテスト。
%
%   実行:  swipl -g run_tests -t halt test_hello.pl

:- use_module(library(plunit)).
:- use_module(hello).

:- begin_tests(hello).

test(あいさつの相手はworld) :-
    hello(Who),
    assertion(Who == "world").

test(相手は一意に決まる) :-
    findall(Who, hello(Who), Whos),
    assertion(Whos == ["world"]).

:- end_tests(hello).

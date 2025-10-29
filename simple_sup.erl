-module(simple_sup).
-behaviour(supervisor).

-export([start_link/0, init/1]).

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

init([]) ->
    % 定义子进程规格
    ChildSpecs = [
        {
            simple_worker,
            {simple_worker, start_link, []},
            permanent,
            5000,
            worker,
            [simple_worker]
        }
    ],
    % 定义监督策略
    SupFlags = #{
        strategy => one_for_one,
        intensity => 1,
        period => 5
    },
    {ok, {SupFlags, ChildSpecs}}.
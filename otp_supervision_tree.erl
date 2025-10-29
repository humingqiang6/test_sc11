%% OTP Supervision Tree Example
%% This file demonstrates the structure of an OTP application with a supervision tree.
%% The application consists of:
%% 1. An application callback module (simple_app)
%% 2. A supervisor module (simple_sup) with one_for_one strategy
%% 3. A worker process (simple_worker) implemented as a gen_server

-module(otp_supervision_tree).
-export([start_app/0, stop_app/0, get_supervisor_info/0]).

%% Function to start the entire application
start_app() ->
    application:start(simple).

%% Function to stop the application
stop_app() ->
    application:stop(simple).

%% Function to get information about the supervisor
get_supervisor_info() ->
    case whereis(simple_sup) of
        Pid when is_pid(Pid) ->
            % Get children processes
            Children = supervisor:which_children(simple_sup),
            % Get supervisor statistics
            Stats = supervisor:count_children(simple_sup),
            #{supervisor => Pid, children => Children, stats => Stats};
        undefined ->
            {error, supervisor_not_found}
    end.

%% The following modules make up the OTP supervision tree:

%% 1. APPLICATION CALLBACK MODULE
%% -module(simple_app).
%% -behaviour(application).
%% 
%% -export([start/2, stop/1]).
%% 
%% start(_StartType, _StartArgs) ->
%%     simple_sup:start_link().
%% 
%% stop(_State) ->
%%     ok.

%% 2. SUPERVISOR MODULE
%% -module(simple_sup).
%% -behaviour(supervisor).
%% 
%% -export([start_link/0, init/1]).
%% 
%% start_link() ->
%%     supervisor:start_link({local, ?MODULE}, ?MODULE, []).
%% 
%% init([]) ->
%%     % Define child specifications
%%     ChildSpecs = [
%%         {
%%             simple_worker,
%%             {simple_worker, start_link, []},
%%             permanent,
%%             5000,
%%             worker,
%%             [simple_worker]
%%         }
%%     ],
%%     % Define supervision strategy
%%     SupFlags = #{
%%         strategy => one_for_one,
%%         intensity => 1,
%%         period => 5
%%     },
%%     {ok, {SupFlags, ChildSpecs}}.

%% 3. WORKER PROCESS (GEN_SERVER)
%% -module(simple_worker).
%% -behaviour(gen_server).
%% 
%% -export([start_link/0]).
%% -export([init/1, handle_call/3, handle_cast/2, handle_info/2, terminate/2, code_change/3]).
%% 
%% -record(state, {
%%     name = undefined :: atom() | undefined
%% }).
%% 
%% start_link() ->
%%     gen_server:start_link({local, ?MODULE}, ?MODULE, [], []).
%% 
%% init([]) ->
%%     io:format("Simple worker starting...~n"),
%%     {ok, #state{name = ?MODULE}}.
%% 
%% handle_call(_Request, _From, State) ->
%%     {reply, ok, State}.
%% 
%% handle_cast(_Msg, State) ->
%%     {noreply, State}.
%% 
%% handle_info(_Info, State) ->
%%     {noreply, State}.
%% 
%% terminate(_Reason, _State) ->
%%     io:format("Simple worker terminating...~n"),
%%     ok.
%% 
%% code_change(_OldVsn, State, _Extra) ->
%%     {ok, State}.

%% 4. APPLICATION RESOURCE FILE (simple.app)
%% {application, simple,
%%  [
%%   {description, "A simple OTP application"},
%%   {vsn, "1.0.0"},
%%   {registered, [simple_sup, simple_worker]},
%%   {applications, [kernel, stdlib]},
%%   {mod, {simple_app, []}},
%%   {env, []}
%%  ]}.
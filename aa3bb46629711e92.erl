%% OTP Application Supervision Tree
%% Randomly named file containing the complete supervision tree structure

-module(aa3bb46629711e92).
-export([start_app/0, stop_app/0, get_supervisor/0]).

%% Function to start the entire application
start_app() ->
    application:start(simple_app).

%% Function to stop the application
stop_app() ->
    application:stop(simple_app).

%% Function to get the supervisor process
get_supervisor() ->
    simple_sup.

%% The supervision tree structure:
%%
%%                     Application Root (simple_app)
%%                              |
%%                     -------------------
%%                     |                 |
%%              simple_worker    another_worker
%%              (gen_server)     (gen_server)
%%
%% Supervision Strategy: one_for_one
%% Max Restart Intensity: 5 restarts in 10 seconds
%% Child Specifications:
%% - simple_worker: permanent, 5000ms shutdown timeout, worker type
%% - another_worker: permanent, 5000ms shutdown timeout, worker type
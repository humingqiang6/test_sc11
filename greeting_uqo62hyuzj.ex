defmodule RandomGreeting do
  @moduledoc """
  A module that provides greeting functions with a randomly generated filename.
  """

  @doc """
  Returns a personalized greeting message.
  """
  def hello(name) do
    "Hello, #{name}! Welcome to the wonderful world of Elixir programming."
  end

  @doc """
  Returns a generic greeting message.
  """
  def hello do
    "Hello! Welcome to Elixir programming."
  end

  @doc """
  Returns a farewell message.
  """
  def goodbye(name) do
    "Goodbye, #{name}! May your Elixir journey be filled with success."
  end
end
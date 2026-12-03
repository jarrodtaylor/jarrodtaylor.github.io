defmodule Site.Application do
  use Application

  alias Site.{Server, Watcher}

  @source Application.compile_env!(:site, :source)
  @target Application.compile_env!(:site, :target)

  def start(_type, _args) do
    children = [
      {Bandit, plug: Server},
      {Watcher, [@source, @target]}
    ]

    Supervisor.start_link(children, strategy: :one_for_one, name: Supervisor)
  end
end

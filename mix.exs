defmodule Site.MixProject do
  use Mix.Project

  def project do
    [
      app: :site,
      version: "0.0.0",
      elixir: "~> 1.20",
      start_permanent: Mix.env() == :prod,
      deps: deps()
    ]
  end

  def application do
    [
      extra_applications: [:logger],
      mod: {Site.Application, []}
    ]
  end

  defp deps do
    [
      {:bandit, "~> 1.15"},
      {:esbuild, "~> 0.10"},
      {:file_system, "~> 1.1"},
      {:mdex, "~> 0.15"},
      {:phoenix_live_view, "~> 1.2"},
      {:yaml_elixir, "~> 2.12"}
    ]
  end
end

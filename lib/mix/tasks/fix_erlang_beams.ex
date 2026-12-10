defmodule Mix.Tasks.FixErlangBeams do
  @moduledoc """
  Compiles Erlang source files that rebar3 fails to compile on OTP 29
  due to rebar3_lint (katana_code) plugin failures.

  Affected packages: telemetry, telemetry_poller
  """
  use Mix.Task

  @shortdoc "Fixes missing Erlang .beam files not compiled by rebar3 on OTP 29"

  @packages [
    {"telemetry", ["telemetry"]},
    {"telemetry_poller", ["telemetry_poller"]}
  ]

  def run(_args) do
    env = Mix.env() |> to_string()

    for {pkg, modules} <- @packages do
      src_dir = Path.join(["deps", pkg, "src"])
      include_dir = Path.join(["deps", pkg, "src"])
      ebin_dir = Path.join(["_build", env, "lib", pkg, "ebin"])

      for mod <- modules do
        src = Path.join(src_dir, "#{mod}.erl")
        beam = Path.join(ebin_dir, "#{mod}.beam")

        if File.exists?(src) and not File.exists?(beam) do
          Mix.shell().info("Compiling missing #{mod}.erl for #{pkg}")

          telemetry_include = Path.join(["deps", "telemetry", "src"])
          poller_include = Path.join(["deps", "telemetry_poller", "src"])

          args = [
            "-I",
            include_dir,
            "-I",
            telemetry_include,
            "-I",
            poller_include,
            "-o",
            ebin_dir,
            src
          ]

          case System.cmd("erlc", args, stderr_to_stdout: true) do
            {_, 0} -> Mix.shell().info("  -> #{mod}.beam compiled successfully")
            {output, _} -> Mix.shell().error("  -> Failed: #{output}")
          end
        end
      end
    end
  end
end

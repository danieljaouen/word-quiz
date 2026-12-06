defmodule WordQuizWeb.Plugs.TrustedProxy do
  @moduledoc """
  `Plug.RewriteOn`, but only for requests from a trusted proxy.

  `CF-Connecting-IP` and the `X-Forwarded-*` headers are believed only
  when the connection comes from this machine or a private network
  (`127.0.0.0/8`, `10.0.0.0/8`, `172.16.0.0/12`, `192.168.0.0/16`, `::1`,
  `fc00::/7`): cloudflared, or the reverse proxy in front of the app.
  From anyone else they are removed, so a client reaching the app directly
  can't pick the IP address the rate limit counts, or the scheme and host
  the app thinks it was asked for.

      plug WordQuizWeb.Plugs.TrustedProxy, [{:remote_ip, "cf-connecting-ip"}, :x_forwarded_proto]
  """
  @behaviour Plug

  @impl true
  def init(rewrites) do
    headers =
      Enum.map(rewrites, fn
        {:remote_ip, header} -> header
        :x_forwarded_for -> "x-forwarded-for"
        :x_forwarded_host -> "x-forwarded-host"
        :x_forwarded_port -> "x-forwarded-port"
        :x_forwarded_proto -> "x-forwarded-proto"
      end)

    {Plug.RewriteOn.init(rewrites), headers}
  end

  @impl true
  def call(conn, {rewrite_on, headers}) do
    if trusted?(conn.remote_ip) do
      Plug.RewriteOn.call(conn, rewrite_on)
    else
      Enum.reduce(headers, conn, &Plug.Conn.delete_req_header(&2, &1))
    end
  end

  @doc "Whether `ip` is on this machine or a private network."
  def trusted?({127, _, _, _}), do: true
  def trusted?({10, _, _, _}), do: true
  def trusted?({172, b, _, _}) when b in 16..31, do: true
  def trusted?({192, 168, _, _}), do: true
  def trusted?({0, 0, 0, 0, 0, 0, 0, 1}), do: true

  def trusted?({0, 0, 0, 0, 0, 0xFFFF, ab, cd}),
    do: trusted?({div(ab, 256), rem(ab, 256), div(cd, 256), rem(cd, 256)})

  def trusted?({a, _, _, _, _, _, _, _}) when Bitwise.band(a, 0xFE00) == 0xFC00, do: true
  def trusted?(_), do: false
end

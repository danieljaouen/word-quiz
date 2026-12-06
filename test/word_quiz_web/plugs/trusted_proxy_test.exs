defmodule WordQuizWeb.Plugs.TrustedProxyTest do
  use ExUnit.Case, async: true

  import Plug.Test
  import Plug.Conn

  alias WordQuizWeb.Plugs.TrustedProxy

  @opts TrustedProxy.init([
          {:remote_ip, "cf-connecting-ip"},
          :x_forwarded_host,
          :x_forwarded_proto
        ])

  defp request(peer) do
    conn(:get, "/")
    |> Map.put(:remote_ip, peer)
    |> put_req_header("cf-connecting-ip", "198.51.100.7")
    |> put_req_header("x-forwarded-host", "word-quiz.app")
    |> put_req_header("x-forwarded-proto", "https")
    |> TrustedProxy.call(@opts)
  end

  test "a proxy on a private network: its headers are believed" do
    conn = request({172, 17, 0, 2})
    assert conn.remote_ip == {198, 51, 100, 7}
    assert conn.host == "word-quiz.app"
    assert conn.scheme == :https
  end

  test "anyone else: the headers are removed, the peer's own address kept" do
    conn = request({203, 0, 113, 5})
    assert conn.remote_ip == {203, 0, 113, 5}
    assert conn.scheme == :http
    assert get_req_header(conn, "cf-connecting-ip") == []
    assert get_req_header(conn, "x-forwarded-proto") == []
  end

  test "trusted?/1" do
    assert TrustedProxy.trusted?({127, 0, 0, 1})
    assert TrustedProxy.trusted?({192, 168, 1, 1})
    assert TrustedProxy.trusted?({0, 0, 0, 0, 0, 0xFFFF, 0x0A00, 0x0001})
    assert TrustedProxy.trusted?({0xFD00, 0, 0, 0, 0, 0, 0, 1})
    refute TrustedProxy.trusted?({172, 32, 0, 1})
    refute TrustedProxy.trusted?({8, 8, 8, 8})
    refute TrustedProxy.trusted?({0x2001, 0xDB8, 0, 0, 0, 0, 0, 1})
  end
end

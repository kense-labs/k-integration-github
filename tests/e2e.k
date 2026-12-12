import std;
import integration_github from "..";
import net;

fn main() {
    let l = net::listen_tcp("127.0.0.1", 0); assert(l > 0); defer net::close(l);
    let c = net::connect_tcp("127.0.0.1", net::local_port(l), 1000); let peer = net::accept(l, 1000);
    assert(c > 0 && peer > 0); defer net::close(peer); defer net::close(c);
    assert(net::set_timeout(c, 1000, 1000) && net::set_timeout(peer, 1000, 1000));
    let body = "[{\"id\":1,\"full_name\":\"x/y\"},{\"id\":1,\"full_name\":\"x/y\"}]";
    let response = str("HTTP/1.1 200 OK\r\nContent-Length: ", body.len, "\r\n\r\n", body);
    assert(net::write(peer, response) == response.len);
    var out: u8[>..] = [];
    assert(integration_github::list_repos(c, "local", 2, out) && out[..] == "x/y\n");
    var req: u8[>..] = []; assert(net::read(peer, req, 4096) > 0 && find(req, "/user/repos?per_page=100&page=2") >= 0);
    print("E2E OK");
}

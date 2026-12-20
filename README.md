# Personal Vaultwarden Full Stack

## Password manager using Docker compose, lives on a repurposed MacBook running headless Linux Mint

Personal project utilizing a repurposed (previously out of commission) MacBook now running a headless Linux Mint.
Docker based project utilizing five containers:

`Vaultwarden`: The community maintained, self-hostable version of Bitwarden. This is the password manager itself.

`WG-Easy`: A community maintained Docker image of Wireguard with an administrator web UI served over port 51821. I use this for remote administrator access to Vaultwarden and the server itself.

`Caddy`: A reverse-proxy that automatically retrieves TLS/SSL certificates from Let's Encrypt, and serves my Vaultwarden UI, and WG-Easy admin UI over HTTPS.

`DNSmasq`: A DNS server that resolves my domain name to the servers private LAN address. (Necessary for at-home use, due to my router not supporting hairpin NAT.)

`Vaultwarden-backup`: Uses Rclone to send a nightly backup of the encrypted password database to my personal desktop PC.

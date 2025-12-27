From: "zkourouma" <zkourouma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ivpn-service: Add v2ray support
Date: Sat, 27 Dec 2025 20:25:20 +0000
Message-ID: <474377.c3694204125@nixpkgs.nixlore.dev>
In-Reply-To: <474377@nixpkgs.nixlore.dev>
References: <474377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474377#issuecomment-3694204125
X-GitHub-Login: zkourouma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it worked locally `[netinf] Shell exec: /nix/store/...-iproute2-6.17.0/bin/ip route` but it was a bit slow. and i may have had `ip` installed anyway for something else. i split the changes into two commits. should i also add the ip binary like we did for the v2ray binary?

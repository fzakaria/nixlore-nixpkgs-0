From: "ojsef39" <ojsef39@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mist-cli: 2.2 -> 2.3
Date: Thu, 18 Jun 2026 10:13:35 +0000
Message-ID: <532942.c4740891669@nixpkgs.nixlore.dev>
In-Reply-To: <532942@nixpkgs.nixlore.dev>
References: <532942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532942#issuecomment-4740891669
X-GitHub-Login: ojsef39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```log
copying path '/nix/store/zy2b11c58p52qi6ca6ashdl3qhfmipxg-zlib-1.3.2' from 'https://cache.nixos.org/'...
error: hash mismatch importing path '/nix/store/i8ykl6jr2x9x3bqv2m8l6gn6i2246lyr-nghttp3-1.15.0';
         specified: sha256:157s6qjhidk6asyg2qg6ga6s5a78hwg2al9dyaw8sxx8759q2qx6
         got:       sha256:07svi88q1qg2iyl50y9h19riy8mpcs2x3gw1rls264b6aq696xcs
copying path '/nix/store/q85xpfzijmafxpx3b2fi3bi63anabz1d-gzip-1.14' from 'https://cache.nixos.org/'...
copying path '/nix/store/6y9n87w9lsk3x0fscm6kfirk3ssc0syr-jq-1.8.1' from 'https://cache.nixos.org/'...
```
not sure if this is actually related to my change here

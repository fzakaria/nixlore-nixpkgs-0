From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] nodejs_24: 24.7.0 -> 24.8.0
Date: Sat, 20 Sep 2025 22:12:32 +0000
Message-ID: <442887.c3315292478@nixpkgs.nixlore.dev>
In-Reply-To: <442887@nixpkgs.nixlore.dev>
References: <442887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442887#issuecomment-3315292478
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Already failing on stable:

- [nodePackages.cdktf-cli.aarch64-darwin](https://hydra.nixos.org/build/306653179)
- [nodePackages.esy.aarch64-darwin](https://hydra.nixos.org/build/306653184)
- [nodePackages_latest.keyoxide.aarch64-darwin](https://hydra.nixos.org/build/306653579)
- [nodePackages_latest.vega-cli.aarch64-darwin](https://hydra.nixos.org/build/306653664)
- [nodePackages_latest.vega-lite.aarch64-darwin](https://hydra.nixos.org/build/306653665)

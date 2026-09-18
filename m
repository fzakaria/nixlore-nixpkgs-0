From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.elpi: 3.7.1 -> 3.8.0
Date: Fri, 18 Sep 2026 11:39:42 +0000
Message-ID: <564487.rc4046369826@nixpkgs.nixlore.dev>
In-Reply-To: <564487.patch.e12ac3d04435@nixpkgs.nixlore.dev>
References: <564487@nixpkgs.nixlore.dev> <564487.patch.e12ac3d04435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564487#discussion_r4046369826
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/elpi/default.nix b/pkgs/development/ocaml-modules/elpi/default.nix

please change `sha256` to `hash` instead

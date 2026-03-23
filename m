From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cadabra2: fix build with boost 1.89
Date: Mon, 23 Mar 2026 07:49:49 +0000
Message-ID: <502383.rc2973398070@nixpkgs.nixlore.dev>
In-Reply-To: <502383.patch.fa4524b57529@nixpkgs.nixlore.dev>
References: <502383@nixpkgs.nixlore.dev> <502383.patch.fa4524b57529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502383#discussion_r2973398070
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cadabra2/package.nix b/pkgs/by-name/ca/cadabra2/package.nix

How about upgrade to `2.5.14-p1` which include commit https://github.com/kpeeters/cadabra2/commit/0afcc652660a5c1101de6541b65f6b8869b7ce0a ?

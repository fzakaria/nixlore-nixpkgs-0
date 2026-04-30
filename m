From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] frama-c: 31.0 -> 32.1
Date: Thu, 30 Apr 2026 08:59:20 +0000
Message-ID: <512924.rc3166770500@nixpkgs.nixlore.dev>
In-Reply-To: <512924.patch.13517922bd15@nixpkgs.nixlore.dev>
References: <512924@nixpkgs.nixlore.dev> <512924.patch.13517922bd15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512924#discussion_r3166770500
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/frama-c/default.nix b/pkgs/development/ocaml-modules/frama-c/default.nix

The `frama-c` OCaml library now also depends on `ppx_inline_test`.

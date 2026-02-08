From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add SPIRE NixOS Module
Date: Sun, 08 Feb 2026 16:50:59 +0000
Message-ID: <481447.rc2779507799@nixpkgs.nixlore.dev>
In-Reply-To: <481447.rc2779499655@nixpkgs.nixlore.dev>
References: <481447@nixpkgs.nixlore.dev> <481447.rc2779499655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481447#discussion_r2779507799
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix

Non of the other formats are documented there except for yaml, toml ini and json. Hcl1 seems obscure enough that i dont know if we should waste words on it over there.  Seems weird to document a pkgs thing in the nixos docs to me. Just my two cents

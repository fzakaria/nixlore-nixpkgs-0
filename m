From: "jeafleohj" <jeafleohj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: codex
Date: Mon, 29 Jun 2026 00:47:35 +0000
Message-ID: <536319.c4828070522@nixpkgs.nixlore.dev>
In-Reply-To: <536319@nixpkgs.nixlore.dev>
References: <536319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536319#issuecomment-4828070522
X-GitHub-Login: jeafleohj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `x86_64-linux` Hydra tail log shows a successful build:

https://hydra.nixos.org/build/333451674/nixlog/4/tail

I don't see the reported `ripgrep` error in the build log, so the issue seems unrelated to the `codex` build itself

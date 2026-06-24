From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/system-path: don't link `/etc/xdg/` uncoditionally"
Date: Wed, 24 Jun 2026 05:33:09 +0000
Message-ID: <534752.c4786200451@nixpkgs.nixlore.dev>
In-Reply-To: <534752@nixpkgs.nixlore.dev>
References: <534752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534752#issuecomment-4786200451
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this PR rebuilds all NixOS tests

If we're rebuilding all tests, we might as well merge `staging-nixos`.  It's unlucky that kernel updates are probably still two days away.

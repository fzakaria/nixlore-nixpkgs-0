From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gg-jj: fix build by forcing zstd lib
Date: Sun, 15 Nov 2026 00:55:01 +0000
Message-ID: <588390.c6886930810@nixpkgs.nixlore.dev>
In-Reply-To: <588390@nixpkgs.nixlore.dev>
References: <588390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588390#issuecomment-6886930810
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why does this import both `zstd` and `pkgs` -> `pkgs.zstd`?

A brain fart?

Fixed

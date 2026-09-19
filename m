From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Binary cache server seemingly blocks proxy which speeds up connection for certain countries
Date: Sat, 19 Sep 2026 13:48:55 +0000
Message-ID: <564288.c5742396631@nixpkgs.nixlore.dev>
In-Reply-To: <564288@nixpkgs.nixlore.dev>
References: <564288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564288#issuecomment-5742396631
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A mirror maintainer suggests using multiple binary cache servers to find nar files, if 1 mirror misses some nar files, nix searches another mirror.

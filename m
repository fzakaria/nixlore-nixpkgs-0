From: "yuri-becker" <yuri-becker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiddl: init at 3.4.4
Date: Wed, 18 Nov 2026 19:13:40 +0000
Message-ID: <564947.c6988851209@nixpkgs.nixlore.dev>
In-Reply-To: <564947@nixpkgs.nixlore.dev>
References: <564947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564947#issuecomment-6988851209
X-GitHub-Login: yuri-becker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested this PR on aarch64-darwin. 
`nix run github:nixos/nixpkgs/pull/564947/head#tiddl` shows the correct help message.
Download using `nix run github:nixos/nixpkgs/pull/564947/head#tiddl download url ...` works as well.
Thanks :)

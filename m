From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tclPackages_9_0.expect: init at 5.45.4
Date: Mon, 16 Feb 2026 21:32:25 +0000
Message-ID: <490930.rc2814102511@nixpkgs.nixlore.dev>
In-Reply-To: <490930.patch.ff7632f67cd6@nixpkgs.nixlore.dev>
References: <490930@nixpkgs.nixlore.dev> <490930.patch.ff7632f67cd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490930#discussion_r2814102511
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tcl-modules/by-name/ex/expect9/package.nix b/pkgs/development/tcl-modules/by-name/ex/expect9/package.nix

I'd really like to avoid having tcl9 variants of single packages, going for something like #433414 instead.

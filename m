From: "sshine" <sshine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hk: add git to nativeCheckInputs, add sshine to maintainers
Date: Tue, 28 Jul 2026 13:25:52 +0000
Message-ID: <546621.rc3665867404@nixpkgs.nixlore.dev>
In-Reply-To: <546621.rc3665857194@nixpkgs.nixlore.dev>
References: <546621@nixpkgs.nixlore.dev> <546621.rc3665857194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546621#discussion_r3665867404
X-GitHub-Login: sshine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hk/hk/package.nix b/pkgs/by-name/hk/hk/package.nix
> @@ -10,6 +10,7 @@
>    libgit2,
>    openssl,
>    usage,
> +  git,

Yes, I didn't know it existed. I only knew of `gitFull`.

Can this get squash-merged, or should I do this manually?

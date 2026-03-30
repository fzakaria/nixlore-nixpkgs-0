From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unblob: 25.5.26 -> 26.3.30
Date: Mon, 30 Mar 2026 19:27:13 +0000
Message-ID: <504017.rc3011762568@nixpkgs.nixlore.dev>
In-Reply-To: <504017.patch.f260d101a4ce@nixpkgs.nixlore.dev>
References: <504017@nixpkgs.nixlore.dev> <504017.patch.f260d101a4ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504017#discussion_r3011762568
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unblob/package.nix b/pkgs/by-name/un/unblob/package.nix
> @@ -3,7 +3,7 @@
>    libiconv,
>    python3,
>    fetchFromGitHub,
> -  gitUpdater,
> +  nix-update-script,

```suggestion
```

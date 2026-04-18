From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radioboat: 0.3.0 -> 0.6.0
Date: Sat, 18 Apr 2026 11:30:17 +0000
Message-ID: <511128.rc3105071635@nixpkgs.nixlore.dev>
In-Reply-To: <511128.patch.487431d6b075@nixpkgs.nixlore.dev>
References: <511128@nixpkgs.nixlore.dev> <511128.patch.487431d6b075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511128#discussion_r3105071635
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radioboat/package.nix b/pkgs/by-name/ra/radioboat/package.nix
> @@ -2,39 +2,45 @@
> [...]
> -  mpv,
> -  makeWrapper,
>    installShellFiles,
> +  makeWrapper,
> +  mpv,
>    nix-update-script,
> -  testers,
>    radioboat,

No longer needed.

```suggestion
```

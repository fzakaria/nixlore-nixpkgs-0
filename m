From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _010editor: 15.0.2 -> 16.0
Date: Thu, 14 Aug 2025 21:24:07 +0000
Message-ID: <433455.rc2277749683@nixpkgs.nixlore.dev>
In-Reply-To: <433455.patch.e2881bf54c92@nixpkgs.nixlore.dev>
References: <433455@nixpkgs.nixlore.dev> <433455.patch.e2881bf54c92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433455#discussion_r2277749683
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_0/_010editor/package.nix b/pkgs/by-name/_0/_010editor/package.nix
> @@ -8,23 +8,24 @@
>    makeDesktopItem,
>    cups,
>    qt5,
> +  xorg,

This is unused.

```suggestion
```

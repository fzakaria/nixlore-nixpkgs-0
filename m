From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq: 2025-11-14 -> 2025-12-03
Date: Thu, 04 Dec 2025 02:54:23 +0000
Message-ID: <467475.rc2587268989@nixpkgs.nixlore.dev>
In-Reply-To: <467475.rc2587266933@nixpkgs.nixlore.dev>
References: <467475@nixpkgs.nixlore.dev> <467475.rc2587266933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467475#discussion_r2587268989
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qq/qq/sources.nix b/pkgs/by-name/qq/qq/sources.nix
> @@ -1,30 +1,30 @@
> [...]
>    x86_64-darwin = any-darwin;
>    aarch64-linux = {
> -    version = "3.2.21-2025-11-14";
> +    version = "3.2.22-2025-12-03";
>      src = fetchurl {
> -      url = "https://dldir1v6.qq.com/qqfile/qq/QQNT/Linux/QQ_3.2.21_251114_arm64_01.deb";
> -      hash = "sha256-g42PDUobpnajM85ykDUVajJKfGsOGqz2EX3pA9a/fY4=";
> +      url = "https://dldir1v6.qq.com/qqfile/qq/QQNT/Linux/QQ_3.2.22_251203_arm64_01.deb";

The error about self signed certificate is likely to be an ephemeral issue.

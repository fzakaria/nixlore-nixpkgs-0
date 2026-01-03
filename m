From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] toktop: init at 0.1.4
Date: Sat, 03 Jan 2026 01:43:54 +0000
Message-ID: <473438.rc2658638005@nixpkgs.nixlore.dev>
In-Reply-To: <473438.patch.b42fa8516e83@nixpkgs.nixlore.dev>
References: <473438@nixpkgs.nixlore.dev> <473438.patch.b42fa8516e83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473438#discussion_r2658638005
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/toktop/package.nix b/pkgs/by-name/to/toktop/package.nix
> @@ -0,0 +1,33 @@
> +{
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +  pkg-config,
> +  openssl,
> +  ...

```suggestion
```
i guess i missed that one 😅

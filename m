From: "znaniye" <znaniye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisrs: init at 0.1.23
Date: Sun, 26 Jul 2026 23:24:55 +0000
Message-ID: <545837.rc3653679685@nixpkgs.nixlore.dev>
In-Reply-To: <545837.patch.1055f24e8f33@nixpkgs.nixlore.dev>
References: <545837@nixpkgs.nixlore.dev> <545837.patch.1055f24e8f33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545837#discussion_r3653679685
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whisrs/package.nix b/pkgs/by-name/wh/whisrs/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  llvmPackages,
> +  pkg-config,
> +
> +  # buildInputs
> +  alsa-lib,
> +  libxkbcommon,
> +
> +  # passthru

```suggestion
```

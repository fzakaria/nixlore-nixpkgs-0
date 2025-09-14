From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] concourse: init at 7.14.2
Date: Sun, 14 Sep 2025 19:43:53 +0000
Message-ID: <440052.rc2347532018@nixpkgs.nixlore.dev>
In-Reply-To: <440052.patch.1b215da7507f@nixpkgs.nixlore.dev>
References: <440052@nixpkgs.nixlore.dev> <440052.patch.1b215da7507f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440052#discussion_r2347532018
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/concourse/update-script.nix b/pkgs/by-name/co/concourse/update-script.nix
> @@ -0,0 +1,46 @@
> [...]
> +  lib,
> +  pkgs,
> +  nix-update,
> +  elm2nix,
> +  nixfmt,
> +  writeShellScript,
> +  jq,
> +  ...

```suggestion
```

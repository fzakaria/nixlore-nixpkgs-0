From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.bugwarrior: 1.8.0 -> 2.0.0
Date: Sun, 07 Dec 2025 07:02:29 +0000
Message-ID: <465130.rc2596117065@nixpkgs.nixlore.dev>
In-Reply-To: <465130.rc2595331760@nixpkgs.nixlore.dev>
References: <465130@nixpkgs.nixlore.dev> <465130.rc2595331760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465130#discussion_r2596117065
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bugwarrior/default.nix b/pkgs/development/python-modules/bugwarrior/default.nix
> @@ -4,65 +4,64 @@
> [...]
> +    jinja2
> +    lockfile
> +    pydantic
>      python-dateutil
>      pytz
> +    requests
> +    taskw
> +    tomli

Thanks, https://github.com/GothenburgBitFactory/bugwarrior/pull/1157

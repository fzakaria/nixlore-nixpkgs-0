From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] prisma, prisma-engines: 6.19.0 -> 7.0.1
Date: Fri, 19 Dec 2025 15:44:20 +0000
Message-ID: <472380.rc2635498372@nixpkgs.nixlore.dev>
In-Reply-To: <472380.rc2635429856@nixpkgs.nixlore.dev>
References: <472380@nixpkgs.nixlore.dev> <472380.rc2635429856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472380#discussion_r2635498372
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prisma-engines_6/package.nix b/pkgs/by-name/pr/prisma-engines_6/package.nix
> @@ -12,14 +11,14 @@
> [...]
>      owner = "prisma";
>      repo = "prisma-engines";
>      rev = version;
> -    hash = "sha256-icFgoKIrr3fGSVmSczlMJiT5KSb746kVldtrk+Q0wW8=";
> +    hash = "sha256-z3GdnrLEMJIGPKXXbz2wrbiGpuNlgYxqg3iYINYTnPI=";
>    };
>  
>    cargoHash = "sha256-PgCfBcmK9RCA5BMacJ5oYEpo2DnBKx2xPbdLb79yCCY=";

Done another pass, and pretty sure both the source hash and the cargoDeps hash are up to date.

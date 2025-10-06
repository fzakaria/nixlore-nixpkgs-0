From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] OWNERS: add `rocm` team to rocm-modules
Date: Mon, 06 Oct 2025 06:40:35 +0000
Message-ID: <444734.rc2405061057@nixpkgs.nixlore.dev>
In-Reply-To: <444734.rc2404634722@nixpkgs.nixlore.dev>
References: <444734@nixpkgs.nixlore.dev> <444734.rc2404634722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444734#discussion_r2405061057
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/OWNERS b/ci/OWNERS
> @@ -190,6 +190,9 @@ nixos/modules/installer/tools/nix-fallback-paths.nix  @NixOS/nix-team @raitobeza
>  /pkgs/top-level/release-cuda.nix              @NixOS/cuda-maintainers
>  /pkgs/development/cuda-modules                @NixOS/cuda-maintainers
>  
> +# ROCm
> +/pkgs/development/rocm-modules                @NixOS/rocm-maintainers

I'm not sure either. Did pings work before? My assumption was that they didn't, because the team was not added to the Nixpkgs repo. Maybe that assumption is wrong and this only concerned review requests, but not pings.

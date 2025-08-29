From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyinterp: init at 2025.8.1
Date: Fri, 29 Aug 2025 03:34:25 +0000
Message-ID: <437926.rc2309042039@nixpkgs.nixlore.dev>
In-Reply-To: <437926.rc2308619945@nixpkgs.nixlore.dev>
References: <437926@nixpkgs.nixlore.dev> <437926.rc2308619945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437926#discussion_r2309042039
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyinterp/default.nix b/pkgs/development/python-modules/pyinterp/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +  pybind11,
> +
> +  # dependencies
> +  dask,
> +  numpy,
> +  xarray,
> +
> +  # test

Thanks, I have updated it.

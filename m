From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openarc: init at 1.3.0
Date: Wed, 21 Jan 2026 01:55:28 +0000
Message-ID: <479404.rc2710675746@nixpkgs.nixlore.dev>
In-Reply-To: <479404.rc2709964584@nixpkgs.nixlore.dev>
References: <479404@nixpkgs.nixlore.dev> <479404.rc2709964584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479404#discussion_r2710675746
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openarc/package.nix b/pkgs/by-name/op/openarc/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  buildInputs = [
> +    jansson
> +    libidn2
> +    libmilter
> +    openssl
> +  ];
> +

No worries! It happens. :)

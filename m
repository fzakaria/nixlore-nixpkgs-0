From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shiroa: init at 0.3.0
Date: Tue, 18 Aug 2026 23:32:26 +0000
Message-ID: <553373.rc3808894904@nixpkgs.nixlore.dev>
In-Reply-To: <553373.rc3798226448@nixpkgs.nixlore.dev>
References: <553373@nixpkgs.nixlore.dev> <553373.rc3798226448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553373#discussion_r3808894904
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shiroa/package.nix b/pkgs/by-name/sh/shiroa/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +      cc0
> +      cc-by-40
> +      gfl
> +      mit
> +      mpl20
> +      ofl
> +      ufl
> +    ];

I missed that file.  There's no issue with including all the licenses to each component of a project, provided that we're serving them as a single bundle.

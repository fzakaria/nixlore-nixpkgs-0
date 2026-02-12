From: "MeRayORG" <MeRayORG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] remarkable-remember: init at 1.8.2
Date: Thu, 12 Feb 2026 13:22:08 +0000
Message-ID: <489765.rc2798872480@nixpkgs.nixlore.dev>
In-Reply-To: <489765.rc2798602278@nixpkgs.nixlore.dev>
References: <489765@nixpkgs.nixlore.dev> <489765.rc2798602278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489765#discussion_r2798872480
X-GitHub-Login: MeRayORG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/remarkable-remember/package.nix b/pkgs/by-name/re/remarkable-remember/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    homepage = "https://github.com/ds160/remarkable-remember";
> +    description = "A cross-platform management application for your reMarkable tablet.";
> +    license = licenses.mit;
> +    maintainers = with lib.maintainers; [
> +      MeRayORG
> +    ];
> +  };
> +}

Integrated

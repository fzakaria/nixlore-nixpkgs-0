From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: 0.11.1 -> 0.12.2
Date: Thu, 04 Dec 2025 16:39:37 +0000
Message-ID: <428369.rc2589800175@nixpkgs.nixlore.dev>
In-Reply-To: <428369.patch.2e38aa1b3e3b@nixpkgs.nixlore.dev>
References: <428369@nixpkgs.nixlore.dev> <428369.patch.2e38aa1b3e3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428369#discussion_r2589800175
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tracy/cpm-dependencies.nix b/pkgs/by-name/tr/tracy/cpm-dependencies.nix
> @@ -0,0 +1,100 @@
> [...]
> +        owner = "TheLartians";
> +        repo = "PackageProject.cmake";
> +        rev = "v1.11.1";
> +        hash = "sha256-E7WZSYDlss5bidbiWL1uX41Oh6JxBRtfhYsFU19kzIw=";
> +      };
> +    }
> +    {
> +      name = "wayland-protocols";

or this

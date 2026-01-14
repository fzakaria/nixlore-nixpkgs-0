From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audiosource: init at 1.4
Date: Wed, 14 Jan 2026 23:06:14 +0000
Message-ID: <473776.rc2692383267@nixpkgs.nixlore.dev>
In-Reply-To: <473776.patch.11db24873910@nixpkgs.nixlore.dev>
References: <473776@nixpkgs.nixlore.dev> <473776.patch.11db24873910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473776#discussion_r2692383267
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -11035,6 +11018,11 @@
>      githubId = 207392575;
>      name = "Isaac Kabel";
>    };
> +  ikci = {
> +    github = "ikcii";
> +    githubId = 48479629;
> +    name = "ikci";
> +  };

This change should be in a separate (first) commit (`maintainers: add ikci`).

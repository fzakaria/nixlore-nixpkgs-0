From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waves: init at 0.1.39
Date: Wed, 11 Feb 2026 14:55:53 +0000
Message-ID: <489381.rc2793751529@nixpkgs.nixlore.dev>
In-Reply-To: <489381.r3785334242@nixpkgs.nixlore.dev>
References: <489381@nixpkgs.nixlore.dev> <489381.r3785334242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489381#discussion_r2793751529
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -15210,6 +15210,12 @@
> [...]
>      name = "llakala";
>    };
> +  llehouerou = {
> +    email = "laurent@lehouerou.net";
> +    github = "llehouerou";
> +    githubId = 3669155;
> +    name = "Laurent Le Houerou";
> +  };

This needs to be put in another commit `maintainers: add llehouerou` preceding `waves: init at 0.1.39`

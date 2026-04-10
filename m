From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonoscli: init at 0.1.0
Date: Fri, 10 Apr 2026 16:06:46 +0000
Message-ID: <508651.rc3065410649@nixpkgs.nixlore.dev>
In-Reply-To: <508651.patch.ec899328090f@nixpkgs.nixlore.dev>
References: <508651@nixpkgs.nixlore.dev> <508651.patch.ec899328090f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508651#discussion_r3065410649
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -11787,6 +11787,11 @@
>      github = "j0xaf";
>      githubId = 932697;
>    };
> +  j10ccc = {
> +    name = "popWheat";
> +    github = "j10ccc";
> +    githubId = 49830650;
> +  };

Maintainer entry should be added in a separate commit (within this PR! don't open a new one) that _precedes_ newly added content

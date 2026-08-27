From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nls-cli: init at 0.8.0
Date: Thu, 27 Aug 2026 13:11:24 +0000
Message-ID: <543004.rc3872009414@nixpkgs.nixlore.dev>
In-Reply-To: <543004.patch.5f075b390780@nixpkgs.nixlore.dev>
References: <543004@nixpkgs.nixlore.dev> <543004.patch.5f075b390780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543004#discussion_r3872009414
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4795,6 +4795,12 @@
> [...]
>      name = "Alex Wied";
>    };
> +  Cesatorii = {
> +    email = "cesatorii.alt@protonmail.com";
> +    name = "Cesatorii";
> +    github = "Cesatorii";
> +    githubId = 90511595;
> +  };

this should be its own commit as `maintainers: add Cesatorii`

From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pbc: init at 1.0.0
Date: Mon, 01 Sep 2025 08:44:30 +0000
Message-ID: <439102.rc2313299433@nixpkgs.nixlore.dev>
In-Reply-To: <439102.patch.2af434a506c8@nixpkgs.nixlore.dev>
References: <439102@nixpkgs.nixlore.dev> <439102.patch.2af434a506c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439102#discussion_r2313299433
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -26186,6 +26186,11 @@
>      githubId = 47905926;
>      name = "toyboot4e";
>    };
> +  tphanir = {
> +    github = "tphanir";
> +    name = "phani";
> +    githubId = 125972587;
> +  };

maintainer entry should be added in a separate _commit_ within this PR

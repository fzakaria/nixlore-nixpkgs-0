From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoho-mail-desktop: init at 1.7.1
Date: Tue, 18 Nov 2025 20:20:44 +0000
Message-ID: <462953.rc2539609818@nixpkgs.nixlore.dev>
In-Reply-To: <462953.patch.e69232dd1498@nixpkgs.nixlore.dev>
References: <462953@nixpkgs.nixlore.dev> <462953.patch.e69232dd1498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462953#discussion_r2539609818
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -22458,6 +22458,12 @@
> [...]
>      name = "Rohan Rao";
>    };
> +  rohi-devs = {
> +    email = "rohi.devs@gmail.com";
> +    github = "rohi-devs";
> +    githubId = 129837916;
> +    name = "Rohith S";
> +  };

Maintainer entry should be added in a separate commit (within this PR! don't open a new one) that _precedes_ newly added content

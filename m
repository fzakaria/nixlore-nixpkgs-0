From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smithy-cli: init at 1.61.0
Date: Mon, 06 Oct 2025 18:03:23 +0000
Message-ID: <443536.rc2407749247@nixpkgs.nixlore.dev>
In-Reply-To: <443536.patch.499a50a93af7@nixpkgs.nixlore.dev>
References: <443536@nixpkgs.nixlore.dev> <443536.patch.499a50a93af7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443536#discussion_r2407749247
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -9578,6 +9492,12 @@
> [...]
>      name = "Godefroid Chapelle";
>    };
> +  gotha = {
> +    email = "h.georgiev@hotmail.com";
> +    github = "gotha";
> +    githubId = 522391;
> +    name = "Hristo Georgiev";
> +  };

This should be a separate commit, `maintainers: add gotha`

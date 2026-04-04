From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3-mixer: init at 3.2.0
Date: Sat, 04 Apr 2026 19:34:01 +0000
Message-ID: <506231.rc3035959525@nixpkgs.nixlore.dev>
In-Reply-To: <506231.patch.f493239edaf0@nixpkgs.nixlore.dev>
References: <506231@nixpkgs.nixlore.dev> <506231.patch.f493239edaf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506231#discussion_r3035959525
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -13394,6 +13394,12 @@
> [...]
>      matrix = "@j.r:chaos.jetzt";
>    };
> +  jujb233 = {
> +    name = "jujb233";
> +    email = "j3207068746@163.com";
> +    github = "jujb233";
> +    githubId = 191588056;
> +  };

please reorder this commit to precede the "init" commit for sdl3-mixer

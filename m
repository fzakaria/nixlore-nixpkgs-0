From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust-ui-cli: package init at 0.3.12
Date: Sun, 05 Apr 2026 09:35:01 +0000
Message-ID: <506881.rc3036645803@nixpkgs.nixlore.dev>
In-Reply-To: <506881.patch.c371bf3c70e7@nixpkgs.nixlore.dev>
References: <506881@nixpkgs.nixlore.dev> <506881.patch.c371bf3c70e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506881#discussion_r3036645803
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -28772,6 +28772,12 @@
> [...]
>      name = "Daniel Nilsson";
>    };
> +  vrashabh-sontakke = {
> +    email = "vrashabhsontakke@outlook.com";
> +    github = "Vrashabh-Sontakke";
> +    githubId = 86019029;
> +    name = "Vrashabh Sontakke";
> +  };

Maintainer entry should be added in a separate commit (within this PR! don't open a new one) that _precedes_ newly added content

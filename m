From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iio-niri: init at 1.2.1
Date: Wed, 22 Oct 2025 18:46:02 +0000
Message-ID: <454551.rc2453043981@nixpkgs.nixlore.dev>
In-Reply-To: <454551.patch.934a9ff265fc@nixpkgs.nixlore.dev>
References: <454551@nixpkgs.nixlore.dev> <454551.patch.934a9ff265fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454551#discussion_r2453043981
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -28952,6 +28952,11 @@
>      githubId = 1329212;
>      name = "Andy Zhang";
>    };
> +  zhaithizaliel = {
> +    name = "Zhaith Izaliel";
> +    github = "Zhaith-Izaliel";
> +    githubId = 39216756;
> +  };

Maintainer entry should be added in a separate commit (within this PR! don't open a new one) that _precedes_ newly added content

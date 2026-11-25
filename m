From: "avlnoir" <avlnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rakazo: init at 0.16.0
Date: Wed, 25 Nov 2026 10:28:50 +0000
Message-ID: <592919.rc4693546121@nixpkgs.nixlore.dev>
In-Reply-To: <592919.patch.8000594bd19a@nixpkgs.nixlore.dev>
References: <592919@nixpkgs.nixlore.dev> <592919.patch.8000594bd19a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592919#discussion_r4693546121
X-GitHub-Login: avlnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -33074,6 +33074,12 @@
> [...]
>      email = "yes@ysnt.live";
>    };
> +  yswtrue = {
> +    email = "a365039311@gmail.com";
> +    github = "yswtrue";
> +    githubId = 1270490;
> +    name = "roy";
> +  };

Please split the maintainer addition into a separate commit titled "maintainers: add yswtrue", as required by the "maintainer guidelines"

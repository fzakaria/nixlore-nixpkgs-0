From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: drop olifloof/oliviafloof
Date: Wed, 27 Aug 2025 17:44:36 +0000
Message-ID: <437599.rc2304852603@nixpkgs.nixlore.dev>
In-Reply-To: <437599.patch.bbfb8e6ba04f@nixpkgs.nixlore.dev>
References: <437599@nixpkgs.nixlore.dev> <437599.patch.bbfb8e6ba04f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437599#discussion_r2304852603
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -19041,11 +19041,11 @@
>      githubId = 14004859;
>      name = "Ole Mussmann";
>    };
> -  olifloof = {
> +  oliviafloof = {

When you change the handle, you'll also need to update the package files where this is used to reference you.

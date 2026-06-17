From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kr106: init to 2.5.13
Date: Wed, 17 Jun 2026 12:39:02 +0000
Message-ID: <532108.rc3428150599@nixpkgs.nixlore.dev>
In-Reply-To: <532108.patch.61bfac53212a@nixpkgs.nixlore.dev>
References: <532108@nixpkgs.nixlore.dev> <532108.patch.61bfac53212a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532108#discussion_r3428150599
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2,15 +2,15 @@
> [...]
> -     # Required
> -     name = "Your name";
> -     github = "GithubUsername";
> -     githubId = your-github-id;
> +   # Required
> +   name = "Your name";
> +   github = "GithubUsername";
> +   githubId = your-github-id;

Please, get rid of these unrelated changes.

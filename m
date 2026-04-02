From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tusd: init module
Date: Thu, 02 Apr 2026 02:38:38 +0000
Message-ID: <505412.rc3025577236@nixpkgs.nixlore.dev>
In-Reply-To: <505412.patch.130602c0d185@nixpkgs.nixlore.dev>
References: <505412@nixpkgs.nixlore.dev> <505412.patch.130602c0d185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505412#discussion_r3025577236
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -16140,6 +16140,12 @@
> [...]
>      githubId = 37956764;
>    };
> +  m1-s = {
> +    email = "michael@m1-s.com";
> +    github = "m1-s";
> +    githubId = 94642227;
> +    name = "Michael Schneider";
> +  };

this must be in a separate commit.

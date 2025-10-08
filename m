From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-fork: init at 2.57.1
Date: Wed, 08 Oct 2025 20:50:56 +0000
Message-ID: <449687.rc2415007426@nixpkgs.nixlore.dev>
In-Reply-To: <449687.rc2413217922@nixpkgs.nixlore.dev>
References: <449687@nixpkgs.nixlore.dev> <449687.rc2413217922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449687#discussion_r2415007426
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -7020,6 +7020,12 @@
>      name = "Will Dietz";
>      keys = [ { fingerprint = "389A 78CB CD88 5E0C 4701  DEB9 FD42 C7D0 D414 94C8"; } ];
>    };
> +  dudeofawesome = {
> +    email = "tourist-04.iced@icloud.com";
> +    github = "dudeofawesome";
> +    githubId = 1683595;
> +    name = "Louis Orleans";

Since you're using ssh to sign your commits, the instructions are a bit different for you.

I'm not sure we have specific instructions on adding ssh keys.

But your ssh key fingerprint is`llSOkL8Tn5+LOmWa4PDci+dQXZIRy11NSumDiFzNkAM`

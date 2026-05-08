From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] envq: init at 0.1.3
Date: Fri, 08 May 2026 14:30:55 +0000
Message-ID: <511164.rc3209343897@nixpkgs.nixlore.dev>
In-Reply-To: <511164.patch.3b9716406462@nixpkgs.nixlore.dev>
References: <511164@nixpkgs.nixlore.dev> <511164.patch.3b9716406462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511164#discussion_r3209343897
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -26867,6 +26818,12 @@
>      githubId = 4541968;
>      name = "Nova King";
>    };
> +  techouse = {

Should be in a separate commit `maintainers: add techouse`, preceding `envq: init at 0.1.3`

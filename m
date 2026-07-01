From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tt-perf-report: init at 1.2.4
Date: Wed, 01 Jul 2026 10:00:38 +0000
Message-ID: <533431.rc3504949821@nixpkgs.nixlore.dev>
In-Reply-To: <533431.patch.51f1befff29d@nixpkgs.nixlore.dev>
References: <533431@nixpkgs.nixlore.dev> <533431.patch.51f1befff29d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533431#discussion_r3504949821
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -17755,6 +17755,12 @@
>      github = "merrkry";
>      githubId = 124278440;
>    };
> +  mert-kurttutan = {

The changes to this file should be a separate commit `maintainers: add mert-kurttutan`

Other than that it looks good to me.

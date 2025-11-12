From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] team/nim: init
Date: Wed, 12 Nov 2025 13:30:52 +0000
Message-ID: <460881.rc2518322983@nixpkgs.nixlore.dev>
In-Reply-To: <460881.rc2518265557@nixpkgs.nixlore.dev>
References: <460881@nixpkgs.nixlore.dev> <460881.rc2518265557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460881#discussion_r2518322983
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -706,6 +706,16 @@ with lib.maintainers;
> [...]
>  
> +  nim = {
> +    members = [
> +      eveeifyeve
> +      daylinmorgan
> +    ];
> +    scope = "Maintains the nim lanaugage and build tooling.";
> +    shortName = "nim-lang";

Let me know once all members are added to the GitHub team and I will trigger the sync for the .json file.

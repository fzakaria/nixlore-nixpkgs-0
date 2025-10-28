From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/team-list: add darwin-maintainers
Date: Tue, 28 Oct 2025 09:09:12 +0000
Message-ID: <456407.rc2468611537@nixpkgs.nixlore.dev>
In-Reply-To: <456407.rc2468596824@nixpkgs.nixlore.dev>
References: <456407@nixpkgs.nixlore.dev> <456407.rc2468596824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456407#discussion_r2468611537
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -254,6 +254,105 @@ with lib.maintainers;
>      enableFeatureFreezePing = true;
>    };
>  
> +  darwin-maintainers = {

Oh, I see. Took me a while to notice it, sorry! It should be fine now. Thank you! :)

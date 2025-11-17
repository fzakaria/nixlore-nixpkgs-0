From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] cataclysmDDA: Add generic fix-point builder, add bright-nights & the-last-generation, clean-up
Date: Mon, 17 Nov 2025 02:51:08 +0000
Message-ID: <461699.rc2532499856@nixpkgs.nixlore.dev>
In-Reply-To: <461699.patch.932d16582b9e@nixpkgs.nixlore.dev>
References: <461699@nixpkgs.nixlore.dev> <461699.patch.932d16582b9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461699#discussion_r2532499856
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/cataclysm-dda/bn/default.nix b/pkgs/games/cataclysm-dda/bn/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +      of a dead civilization for food, equipment, or, if you are lucky, a vehicle with a full tank of
> +      gas to get you the hell out of there.
> +
> +      Fight to defeat or escape from a wide variety of powerful monstrosities, from zombies to giant
> +      insects to killer robots and things far stranger and deadlier, and against the others like yourself,
> +      who want what you have.
> +
> +      Find a way to stop the Cataclysm ... or become one of its strongest monsters.

Is this from the Bright Nights README? If so, we probably can't use it, since it'd be CC-BY-SA.

From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyphanet: rename from freenet
Date: Thu, 27 Aug 2026 15:30:30 +0000
Message-ID: <554495.rc3873239646@nixpkgs.nixlore.dev>
In-Reply-To: <554495.rc3872073621@nixpkgs.nixlore.dev>
References: <554495@nixpkgs.nixlore.dev> <554495.rc3872073621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554495#discussion_r3873239646
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -466,7 +466,7 @@ in
>        datadog = 76;
>        lighttpd = 77;
>        lightdm = 78;
> -      freenet = 79;
> +      hyphanet = 79;

I used `# freenet = 79; # dynamically allocated as of 2026-08-27` -- I could also mention the rename if that is important.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyphanet: rename from freenet
Date: Thu, 27 Aug 2026 13:19:24 +0000
Message-ID: <554495.rc3872073621@nixpkgs.nixlore.dev>
In-Reply-To: <554495.patch.ed67a1e3aaaa@nixpkgs.nixlore.dev>
References: <554495@nixpkgs.nixlore.dev> <554495.patch.ed67a1e3aaaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554495#discussion_r3872073621
X-GitHub-Login: SuperSandro2000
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

```suggestion
      # hyphanet = 79; was before freenet
```

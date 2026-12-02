From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netboxPlugins.netbox-spatial-lens: init at 0.7.0
Date: Wed, 02 Dec 2026 17:51:38 +0000
Message-ID: <596161.rc4773597614@nixpkgs.nixlore.dev>
In-Reply-To: <596161.patch.866b5883e98a@nixpkgs.nixlore.dev>
References: <596161@nixpkgs.nixlore.dev> <596161.patch.866b5883e98a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596161#discussion_r4773597614
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-spatial-lens/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-spatial-lens/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    hash = "sha256-XKWb1d/2VSo7RYs9TDZuuhVzrOj6AdwcHRptxVWxCio=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +  ];
> +
> +  dependencies = [ ];

```suggestion
```

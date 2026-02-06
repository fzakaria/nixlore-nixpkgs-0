From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lazycommit: init at 1.4.0
Date: Fri, 06 Feb 2026 13:42:29 +0000
Message-ID: <485372.rc2774216700@nixpkgs.nixlore.dev>
In-Reply-To: <485372.patch.bf11ee597009@nixpkgs.nixlore.dev>
References: <485372@nixpkgs.nixlore.dev> <485372.patch.bf11ee597009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485372#discussion_r2774216700
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lazycommit/package.nix b/pkgs/by-name/la/lazycommit/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    owner = "m7medvision";
> +    repo = "lazycommit";
> +    tag = "v${version}";
> +    hash = "sha256-DD3DXTev8WHNkAYDrPY2PISuA8WwKuK0GCLebpn01Rg=";
> +  };
> +
> +  vendorHash = "sha256-4OPCUWXxsAnzxsqZPHhjvhxQQf5Knm7nGqrdjH4I4YY=";
> +  subPackages = [ "." ];

```suggestion
```

Not useful here.

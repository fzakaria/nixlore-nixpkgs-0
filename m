From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.neorg: enable tests
Date: Tue, 14 Apr 2026 21:05:20 +0000
Message-ID: <495851.rc3082515192@nixpkgs.nixlore.dev>
In-Reply-To: <495851.patch.eb70ca30dfa8@nixpkgs.nixlore.dev>
References: <495851@nixpkgs.nixlore.dev> <495851.patch.eb70ca30dfa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495851#discussion_r3082515192
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -885,6 +885,14 @@ in
>    });
>  
>    neorg = prev.neorg.overrideAttrs {
> +

```suggestion
```

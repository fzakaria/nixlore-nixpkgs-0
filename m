From: "woile" <woile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rocmPackages: 7.1.1 -> 7.2.0
Date: Tue, 03 Mar 2026 09:49:33 +0000
Message-ID: <484792.r3881450320@nixpkgs.nixlore.dev>
In-Reply-To: <484792@nixpkgs.nixlore.dev>
References: <484792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484792#pullrequestreview-3881450320
X-GitHub-Login: woile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I built some of the packages on my system with no errors

```sh
nix build 'github:LunNova/nixpkgs/3bc0e6a4c5fc9c8652694b0eaccebd8b1c419f5e#rocmPackages.amdsmi'

nix build 'github:LunNova/nixpkgs/3bc0e6a4c5fc9c8652694b0eaccebd8b1c419f5e#rocmPackages.clr'
```

thanks for the titanic work 💪🏻 🎉

Reviewed-by: woile <woile@users.noreply.github.com>

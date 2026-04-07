From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.habanero: adding missing dependencies
Date: Tue, 07 Apr 2026 00:37:44 +0000
Message-ID: <497160.rc3042329708@nixpkgs.nixlore.dev>
In-Reply-To: <497160.patch.a053f0a80a3d@nixpkgs.nixlore.dev>
References: <497160@nixpkgs.nixlore.dev> <497160.patch.a053f0a80a3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497160#discussion_r3042329708
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/habanero/default.nix b/pkgs/development/python-modules/habanero/default.nix
> @@ -6,6 +6,8 @@
>    httpx,
>    tqdm,
>    urllib3,
> +  packaging,
> +  pyyaml,

```suggestion
```

From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nh: allow independent nh clean service
Date: Mon, 27 Apr 2026 22:25:00 +0000
Message-ID: <513757.rc3150505699@nixpkgs.nixlore.dev>
In-Reply-To: <513757.patch.c5b3f42d6c69@nixpkgs.nixlore.dev>
References: <513757@nixpkgs.nixlore.dev> <513757.patch.c5b3f42d6c69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513757#discussion_r3150505699
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nh.nix b/nixos/modules/programs/nh.nix
> @@ -77,11 +77,6 @@ in
>  
>      assertions = [
>        # Not strictly required but probably a good assertion to have

```suggestion
```

From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitsas: 5.11.1 -> 5.12
Date: Wed, 02 Dec 2026 14:28:31 +0000
Message-ID: <596623.rc4771097527@nixpkgs.nixlore.dev>
In-Reply-To: <596623.patch.04b78ef22436@nixpkgs.nixlore.dev>
References: <596623@nixpkgs.nixlore.dev> <596623.patch.04b78ef22436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596623#discussion_r4771097527
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kitsas/package.nix b/pkgs/by-name/ki/kitsas/package.nix

```suggestion
    changelog = "https://github.com/artoh/kitupiikki/releases/tag/v.${finalAttrs.version}";
```

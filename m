From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envdiff: init at 0.2.1
Date: Thu, 21 May 2026 21:56:26 +0000
Message-ID: <481387.rc3284582024@nixpkgs.nixlore.dev>
In-Reply-To: <481387.patch.d713a4791fff@nixpkgs.nixlore.dev>
References: <481387@nixpkgs.nixlore.dev> <481387.patch.d713a4791fff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481387#discussion_r3284582024
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/envdiff/package.nix b/pkgs/by-name/en/envdiff/package.nix

```suggestion
    changelog = "https://github.com/GBerghoff/envdiff/releases/tag/${finalAttrs.src.tag}";
```
nit

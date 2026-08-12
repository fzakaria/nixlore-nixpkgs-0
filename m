From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] various: meta.changelog
Date: Wed, 12 Aug 2026 21:29:45 +0000
Message-ID: <551919.rc3770478851@nixpkgs.nixlore.dev>
In-Reply-To: <551919.patch.763fd676169c@nixpkgs.nixlore.dev>
References: <551919@nixpkgs.nixlore.dev> <551919.patch.763fd676169c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551919#discussion_r3770478851
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-direnv/package.nix b/pkgs/by-name/ni/nix-direnv/package.nix

```suggestion
    tag = finalAttrs.version;
```
Couldn't hurt, while you're here.

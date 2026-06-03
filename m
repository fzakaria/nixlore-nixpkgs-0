From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xendmail: init at 0.5.0
Date: Wed, 03 Jun 2026 15:18:20 +0000
Message-ID: <507982.rc3349704790@nixpkgs.nixlore.dev>
In-Reply-To: <507982.patch.38a3f6fa39eb@nixpkgs.nixlore.dev>
References: <507982@nixpkgs.nixlore.dev> <507982.patch.38a3f6fa39eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507982#discussion_r3349704790
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xendmail/package.nix b/pkgs/by-name/xe/xendmail/package.nix

```suggestion
    tag = "v${finalAttrs.version}";
```

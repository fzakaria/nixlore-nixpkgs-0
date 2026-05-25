From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] larksuite: init at 7.59.12
Date: Mon, 25 May 2026 14:22:18 +0000
Message-ID: <492376.rc3298650770@nixpkgs.nixlore.dev>
In-Reply-To: <492376.patch.08d03995143f@nixpkgs.nixlore.dev>
References: <492376@nixpkgs.nixlore.dev> <492376.patch.08d03995143f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492376#discussion_r3298650770
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/larksuite/package.nix b/pkgs/by-name/la/larksuite/package.nix

```suggestion
```
Can be moved into `stdenv.mkDerivation`
Also need to change PR title `larksuite: init at 7.59.12` -> `larksuite: init at 7.62.9`

From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dracut: 059 -> 111
Date: Sat, 02 May 2026 14:08:54 +0000
Message-ID: <512485.rc3176735702@nixpkgs.nixlore.dev>
In-Reply-To: <512485.patch.92eda65330c6@nixpkgs.nixlore.dev>
References: <512485@nixpkgs.nixlore.dev> <512485.patch.92eda65330c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512485#discussion_r3176735702
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/dracut/package.nix b/pkgs/by-name/dr/dracut/package.nix

```suggestion
strictDeps = true;
__structuredAttrs = true;
```
nit, feel free to disregard

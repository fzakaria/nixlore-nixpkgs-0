From: "mimame" <mimame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] carapace: 1.8.1 -> 1.8.2
Date: Wed, 04 Nov 2026 14:39:53 +0000
Message-ID: <582839.rc4468922100@nixpkgs.nixlore.dev>
In-Reply-To: <582839.patch.665a9f043f5f@nixpkgs.nixlore.dev>
References: <582839@nixpkgs.nixlore.dev> <582839.patch.665a9f043f5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582839#discussion_r4468922100
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/carapace/package.nix b/pkgs/by-name/ca/carapace/package.nix

```suggestion
    homepage = "https://carapace.sh/";
    changelog = "https://github.com/carapace-sh/carapace-bin/releases/tag/v${finalAttrs.version}";
```

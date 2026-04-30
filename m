From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oversteer: fix changelog url
Date: Thu, 30 Apr 2026 08:29:29 +0000
Message-ID: <515000.rc3166610942@nixpkgs.nixlore.dev>
In-Reply-To: <515000.patch.cd5dd79f0b12@nixpkgs.nixlore.dev>
References: <515000@nixpkgs.nixlore.dev> <515000.patch.cd5dd79f0b12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515000#discussion_r3166610942
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ov/oversteer/package.nix b/pkgs/by-name/ov/oversteer/package.nix

```suggestion
    changelog = "https://github.com/berarma/oversteer/releases/tag/v${version}";
```

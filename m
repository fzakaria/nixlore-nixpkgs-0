From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appium-inspector: 2026.9.2 -> 2026.11.6
Date: Sun, 29 Nov 2026 03:01:34 +0000
Message-ID: <594708.rc4729806577@nixpkgs.nixlore.dev>
In-Reply-To: <594708.patch.91a2b8acd8eb@nixpkgs.nixlore.dev>
References: <594708@nixpkgs.nixlore.dev> <594708.patch.91a2b8acd8eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594708#discussion_r4729806577
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/appium-inspector/package.nix b/pkgs/by-name/ap/appium-inspector/package.nix

```suggestion
    changelog = "https://github.com/appium/appium-inspector/releases/tag/${finalAttrs.src.tag}";
```

From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wealthfolio-server: 3.13.0 -> 3.13.1
Date: Fri, 20 Nov 2026 11:35:22 +0000
Message-ID: <590769.rc4641942725@nixpkgs.nixlore.dev>
In-Reply-To: <590769.patch.5eac7458dfe2@nixpkgs.nixlore.dev>
References: <590769@nixpkgs.nixlore.dev> <590769.patch.5eac7458dfe2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590769#discussion_r4641942725
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wealthfolio-server/package.nix b/pkgs/by-name/we/wealthfolio-server/package.nix

```suggestion
      changelog = "https://github.com/wealthfolio/wealthfolio/releases/tag/${finalAttrs.src.tag}";
```

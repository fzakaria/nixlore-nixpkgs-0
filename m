From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vunnel: 0.63.1 -> 0.64.0
Date: Wed, 30 Sep 2026 11:26:06 +0000
Message-ID: <568576.rc4144035134@nixpkgs.nixlore.dev>
In-Reply-To: <568576.patch.60f1dbabaa59@nixpkgs.nixlore.dev>
References: <568576@nixpkgs.nixlore.dev> <568576.patch.60f1dbabaa59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568576#discussion_r4144035134
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vu/vunnel/package.nix b/pkgs/by-name/vu/vunnel/package.nix

```suggestion
  __darwinAllowLocalNetworking = true;
```

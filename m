From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixd: fix the build against `boost-1.89`
Date: Sun, 08 Feb 2026 14:35:04 +0000
Message-ID: <487541.rc2779345133@nixpkgs.nixlore.dev>
In-Reply-To: <487541.patch.4d93eb267478@nixpkgs.nixlore.dev>
References: <487541@nixpkgs.nixlore.dev> <487541.patch.4d93eb267478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487541#discussion_r2779345133
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/nixd/default.nix b/pkgs/development/tools/language-servers/nixd/default.nix

```suggestion
        # Pull upstream fix for boost-1.89 & boost 1.87 support:
```

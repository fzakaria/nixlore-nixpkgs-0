From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gonzo: 0.3.0 -> 0.4.2
Date: Mon, 02 Mar 2026 21:24:47 +0000
Message-ID: <495174.rc2874734814@nixpkgs.nixlore.dev>
In-Reply-To: <495174.patch.21b115ac4205@nixpkgs.nixlore.dev>
References: <495174@nixpkgs.nixlore.dev> <495174.patch.21b115ac4205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495174#discussion_r2874734814
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gonzo/package.nix b/pkgs/by-name/go/gonzo/package.nix

```suggestion
    changelog = "https://github.com/control-theory/gonzo/releases/tag/${finalAttrs.src.tag}";
```

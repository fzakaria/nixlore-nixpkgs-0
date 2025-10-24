From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ripgrep: test failures
Date: Fri, 24 Oct 2025 08:55:20 +0000
Message-ID: <454852.c3441932657@nixpkgs.nixlore.dev>
In-Reply-To: <454852@nixpkgs.nixlore.dev>
References: <454852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454852#issuecomment-3441932657
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Working again.

```
nixpkgs.url = "github:nixos/nixpkgs?branch=staging-next&rev=adb3e647b95272d62fd6d164d6fa698078bce7c4";
nixpkgs.url = "github:nixos/nixpkgs?branch=nixpkgs-unstable&rev=d5faa84122bc0a1fd5d378492efce4e289f8eac1";
```

https://github.com/NixOS/nixpkgs/commit/adb3e647b95272d62fd6d164d6fa698078bce7c4
https://github.com/NixOS/nixpkgs/commit/d5faa84122bc0a1fd5d378492efce4e289f8eac1

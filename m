From: "tuxflo" <tuxflo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zellij: unable to install because of rustc dependency
Date: Sat, 25 Apr 2026 07:24:27 +0000
Message-ID: <512867.c4318447823@nixpkgs.nixlore.dev>
In-Reply-To: <512867@nixpkgs.nixlore.dev>
References: <512867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512867#issuecomment-4318447823
X-GitHub-Login: tuxflo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just checked again: 

```sh
nix run github:nixos/nixpkgs/nixos-unstable#zellij
```
is working. So unstable seems to be fine., no idea why it didn't work last time.

From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: readest: edge tts not working
Date: Sun, 09 Nov 2025 21:06:44 +0000
Message-ID: <460101.c3508837176@nixpkgs.nixlore.dev>
In-Reply-To: <460101@nixpkgs.nixlore.dev>
References: <460101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460101#issuecomment-3508837176
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. Do older versions work?

```shellSession
# 0.9.90
nix run github:nixos/nixpkgs/aed67158fcece24f16a20dc101ef70631d9ea44b#readest 

# 0.9.88
nix run github:nixos/nixpkgs/37f92ce51ef5c383fd839fac8a34f0bb8d6ce11a#readest 
```

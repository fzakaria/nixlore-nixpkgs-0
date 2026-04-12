From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: add warning on no updated channels
Date: Sun, 12 Apr 2026 15:54:04 +0000
Message-ID: <508121.c4231860154@nixpkgs.nixlore.dev>
In-Reply-To: <508121@nixpkgs.nixlore.dev>
References: <508121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508121#issuecomment-4231860154
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on my flake system:
```
warning: no channels to update
warning: upgrading channels does not upgrade your flake-based system!
building the system configuration...
```

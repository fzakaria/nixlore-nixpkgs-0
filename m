From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: add extraPackages to extend XDG_DATA_DIRS
Date: Wed, 08 Apr 2026 17:57:42 +0000
Message-ID: <507768.c4208355746@nixpkgs.nixlore.dev>
In-Reply-To: <507768@nixpkgs.nixlore.dev>
References: <507768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507768#issuecomment-4208355746
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both build as well:

```
/nix/store/p8fsdcyrvrmlnnd0d9jz4bf7abqdjy4i-nixos-system-nixos-26.05pre708350.gfedcba
/nix/store/4il9q8liy8k2bh3l9sp5wilnj44di2ar-nixos-system-nixos-26.05pre708350.gfedcba
```

Thank you for the contribution!

I've added the backport label as well -- this isn't a breaking change (unless someone was counting the number of attribute names) and is a good quality of life improvement.

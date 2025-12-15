From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Reapply] Minor `check-meta.nix` optimisations and cleanups
Date: Mon, 15 Dec 2025 14:34:31 +0000
Message-ID: <471029.c3655976221@nixpkgs.nixlore.dev>
In-Reply-To: <471029@nixpkgs.nixlore.dev>
References: <471029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471029#issuecomment-3655976221
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to be sure, I rechecked
```bash
nix build -f nixos/release-small.nix nixpkgs.release-checks
```

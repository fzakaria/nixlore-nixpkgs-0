From: "mlyxshi" <mlyxshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix-unwrapped: init at 25.07.1
Date: Wed, 04 Mar 2026 17:15:51 +0000
Message-ID: <496253.rc2885046072@nixpkgs.nixlore.dev>
In-Reply-To: <496253.rc2884682376@nixpkgs.nixlore.dev>
References: <496253@nixpkgs.nixlore.dev> <496253.rc2884682376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496253#discussion_r2885046072
X-GitHub-Login: mlyxshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helix/update.sh b/pkgs/by-name/he/helix/update.sh

```
nix-shell maintainers/scripts/update.nix --argstr package helix

Going to be running update for following packages:
 - helix-25.07.1

Press Enter key to continue...

Running update for:
Enqueuing group of 1 packages
 - helix-25.07.1: UPDATING ...
 - helix-25.07.1: DONE.

Packages updated!
```
It works

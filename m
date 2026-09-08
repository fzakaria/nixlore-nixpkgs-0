From: "DerRockWolf" <DerRockWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: `build-vm` & `build-image` doesn't respect `--specialisation`
Date: Tue, 08 Sep 2026 05:50:34 +0000
Message-ID: <555715.c5579964216@nixpkgs.nixlore.dev>
In-Reply-To: <555715@nixpkgs.nixlore.dev>
References: <555715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555715#issuecomment-5579964216
X-GitHub-Login: DerRockWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In #558909 it was fixed for `build-vm` & `build-vm-with-bootloader`. `build-image` is NOT implemented in the PR.

I'll created a new bug for `build-image`.
Edit: opened https://github.com/NixOS/nixpkgs/issues/561153

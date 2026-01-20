From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild: switch fails in emergency mode or nixos-enter chroot
Date: Tue, 20 Jan 2026 22:20:14 +0000
Message-ID: <482080.c3775220808@nixpkgs.nixlore.dev>
In-Reply-To: <482080@nixpkgs.nixlore.dev>
References: <482080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482080#issuecomment-3775220808
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like an issue with `switch-to-configuration` and not `nixos-rebuild` per se.

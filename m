From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/amazon-image: optional erofs Nix store and ESP size
Date: Thu, 19 Nov 2026 11:56:05 +0000
Message-ID: <590219.c7008375441@nixpkgs.nixlore.dev>
In-Reply-To: <590219@nixpkgs.nixlore.dev>
References: <590219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590219#issuecomment-7008375441
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 590219 --package nixosTests.ec2-nixops --package nixosTests.ec2-image-systemd-boot --package nixosTests.ec2-image-erofs-perlless --package nixosTests.ec2-image-erofs-overlay --package nixosTests.ec2-image-store-compression --package nixosTests.ec2-image --package nixosTests.ec2-image-erofs --package nixosTests.ec2-image-erofs-esp-256m-bios --package nixosTests.nix-store-veritysetup --package nixosTests.ec2-image-erofs-nonix --package nixosTests.ec2-image-erofs-esp-256m --package nixosTests.ec2-image-systemd-boot-erofs-esp-256m`
Commit: `e6a411f8c16f13f1a0a2d96a469296537303b2d7`

---
### `x86_64-linux`

  ✅ 12 tests built:

- nixosTests.ec2-image-store-compression
- nixosTests.nix-store-veritysetup
- nixosTests.ec2-image-erofs-perlless
- nixosTests.ec2-nixops
- nixosTests.ec2-image-erofs-esp-256m-bios
- nixosTests.ec2-image-erofs-esp-256m
- nixosTests.ec2-image
- nixosTests.ec2-image-erofs
- nixosTests.ec2-image-systemd-boot
- nixosTests.ec2-image-erofs-overlay
- nixosTests.ec2-image-systemd-boot-erofs-esp-256m
- nixosTests.ec2-image-erofs-nonix

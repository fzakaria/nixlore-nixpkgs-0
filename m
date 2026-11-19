From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/amazon-image: boot read-only images from a UKI and add dm-verity
Date: Thu, 19 Nov 2026 12:06:08 +0000
Message-ID: <590244.c7008592423@nixpkgs.nixlore.dev>
In-Reply-To: <590244@nixpkgs.nixlore.dev>
References: <590244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590244#issuecomment-7008592423
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 590244 --package nixosTests.ec2-image-erofs-nonix --package nixosTests.ec2-image-uki-erofs-esp-256m --package nixosTests.ec2-image --package nixosTests.ec2-image-erofs-esp-256m --package nixosTests.nix-store-veritysetup --package nixosTests.ec2-image-erofs-verity --package nixosTests.ec2-image-systemd-boot --package nixosTests.ec2-image-erofs-perlless --package nixosTests.ec2-nixops --package nixosTests.ec2-image-erofs-esp-256m-bios --package nixosTests.ec2-image-erofs --package nixosTests.ec2-image-erofs-overlay`
Commit: `dbb887a6f0d16b0d8691f05da37647fcf3aec66d`

---
### `x86_64-linux`

  ✅ 12 tests built:

- nixosTests.nix-store-veritysetup
- nixosTests.ec2-image-erofs-perlless
- nixosTests.ec2-image-erofs
- nixosTests.ec2-image-erofs-verity
- nixosTests.ec2-image-erofs-esp-256m-bios
- nixosTests.ec2-image-erofs-esp-256m
- nixosTests.ec2-image-uki-erofs-esp-256m
- nixosTests.ec2-image-systemd-boot
- nixosTests.ec2-image-erofs-nonix
- nixosTests.ec2-nixops
- nixosTests.ec2-image-erofs-overlay
- nixosTests.ec2-image

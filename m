From: "nkk0" <nkk0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ec2: switch to UEFI + systemd-boot, drop BIOS support
Date: Tue, 14 Apr 2026 19:15:41 +0000
Message-ID: <510022.c4246504103@nixpkgs.nixlore.dev>
In-Reply-To: <510022@nixpkgs.nixlore.dev>
References: <510022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510022#issuecomment-4246504103
X-GitHub-Login: nkk0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're probably keeping BIOS support for now after all but this is partially blocking attestable AMIs. We'll try a different approach.

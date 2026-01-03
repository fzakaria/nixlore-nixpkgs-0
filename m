From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-25.11] cups: 2.4.15 -> 2.4.16
Date: Sat, 03 Jan 2026 09:02:18 +0000
Message-ID: <468820.c3706908989@nixpkgs.nixlore.dev>
In-Reply-To: <468820@nixpkgs.nixlore.dev>
References: <468820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468820#issuecomment-3706908989
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird.  After this PR, I see both `gitFull` and `qt6.qtbase` succeed on Hydra (assuming x86_64-linux for now):
https://hydra.nixos.org/build/318250570
https://hydra.nixos.org/build/317690965

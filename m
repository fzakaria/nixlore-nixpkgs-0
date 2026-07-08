From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python3-eventlib: fix build of blink-qt
Date: Wed, 08 Jul 2026 10:12:18 +0000
Message-ID: <538696.c4913721594@nixpkgs.nixlore.dev>
In-Reply-To: <538696@nixpkgs.nixlore.dev>
References: <538696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538696#issuecomment-4913721594
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python3Packages.python3-eventlib` (which is py 3.14) builds for me on the current `staging-next`, and it looks OK on Hydra as well (includes other platforms): https://hydra.nixos.org/eval/1826967?filter=python3-eventlib

Do I misunderstand something?

From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next-26.05 iteration 9 - 2026-10-16
Date: Sun, 18 Oct 2026 12:48:46 +0000
Message-ID: <575490.c6250106333@nixpkgs.nixlore.dev>
In-Reply-To: <575490@nixpkgs.nixlore.dev>
References: <575490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575490#issuecomment-6250106333
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `lix` fails tests
  https://hydra.nixos.org/build/349830779/step/3/log/tail
  Maintainers: @RaitoBezarius
  
  Triggered by `libarchive` update which I reverted in 3ee3fe490f7

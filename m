From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libusb-compat-0_1: 0.1.8 -> 0.1.9
Date: Thu, 26 Nov 2026 12:58:08 +0000
Message-ID: <589636.r6074517266@nixpkgs.nixlore.dev>
In-Reply-To: <589636@nixpkgs.nixlore.dev>
References: <589636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589636#pullrequestreview-6074517266
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Builds (failures of dependents are already present on staging-nixos)
- Read through https://github.com/libusb/libusb-compat-0.1/releases/tag/v0.1.9, all small things: one memory leak fix, build system maintenance and example fix.
- Diffs look good

I should mention I did not try to build unfree packages.

Reviewed-by: mBornand <mBornand@users.noreply.github.com>

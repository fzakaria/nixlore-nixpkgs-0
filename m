From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_linuxPackages=5Flatest.rtl8821cu:_unstable-2025?= =?utf-8?q?-10-09_->_unstable-2025-=E2=80=A6?=
Date: Sat, 27 Dec 2025 18:48:27 +0000
Message-ID: <474506.r3614403561@nixpkgs.nixlore.dev>
In-Reply-To: <474506@nixpkgs.nixlore.dev>
References: <474506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474506#pullrequestreview-3614403561
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Linux 5.10 has a [dependency failure](https://hydra.nixos.org/job/nixpkgs/unstable/linuxKernel.packages.linux_5_10.rtl8821cu.x86_64-linux), so that's probably why it didn't build. Other than that, this looks good.

Reviewed-by: eljamm <eljamm@users.noreply.github.com>

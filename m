From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_nanoboyadvance:_1.8.2_=E2=86=92_1.8.3-unstable-?= =?utf-8?q?2026-05-17?=
Date: Wed, 01 Jul 2026 17:05:48 +0000
Message-ID: <537471.c4858097219@nixpkgs.nixlore.dev>
In-Reply-To: <537471@nixpkgs.nixlore.dev>
References: <537471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537471#issuecomment-4858097219
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`set -x QT_QPA_PLATFORM xcb` … this env var allow it to work, but still finding if there’s a better solution since it disables HiDPI

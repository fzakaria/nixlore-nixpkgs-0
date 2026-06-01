From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_vintagestory:_1.22.2_=E2=86=92_1.22.3?=
Date: Mon, 01 Jun 2026 19:17:24 +0000
Message-ID: <525965.c4595720591@nixpkgs.nixlore.dev>
In-Reply-To: <525965@nixpkgs.nixlore.dev>
References: <525965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525965#issuecomment-4595720591
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, weird... I guess *their* build pipeline isn't that reproducible 😅 anyways, LGTM! Running nixpkgs-review-gha as a sanity check...

By the way, I guess we could look into `aarch64-darwin` support for this package, but that's obviously out of scope for this PR.

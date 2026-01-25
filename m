From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Backport_to_Stable:_codex_0.63.0_=E2=86=92_0.86.0?=
Date: Sun, 25 Jan 2026 20:33:18 +0000
Message-ID: <480894.c3797202187@nixpkgs.nixlore.dev>
In-Reply-To: <480894@nixpkgs.nixlore.dev>
References: <480894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480894#issuecomment-3797202187
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The updates are merged into the unstable branch, but we manually have to backport the changes, which requires extra effort. Many people who want the latest and greatest are on the unstable branch, which is why we usually don’t backport updates. If you want the latest version, it would be better to use nixpkgs-unstable for codex.

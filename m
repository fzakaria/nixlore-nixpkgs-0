From: "7karni" <7karni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_mindustry:_154.3_=E2=86=92_155.4?=
Date: Fri, 27 Feb 2026 08:20:41 +0000
Message-ID: <492374.c3971493835@nixpkgs.nixlore.dev>
In-Reply-To: <492374@nixpkgs.nixlore.dev>
References: <492374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492374#issuecomment-3971493835
X-GitHub-Login: 7karni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: Upstream commit https://github.com/Anuken/Arc/commit/faea4bb1a60dc05de189d2dc2f7413a0e84681ba adds `duplicatesStrategy = DuplicatesStrategy.EXCLUDE` to `arc-core/build.gradle`. On next version bump, we should re-evaluate if manual adjustment with `substituteInPlace` is still needed

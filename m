From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nanomq:_0.24.5_=E2=86=92_0.24.10?=
Date: Fri, 06 Mar 2026 18:52:07 +0000
Message-ID: <496947.r3905418003@nixpkgs.nixlore.dev>
In-Reply-To: <496947@nixpkgs.nixlore.dev>
References: <496947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496947#pullrequestreview-3905418003
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Confirmed the build of `nanomq` on Linux x86_64. The build of `nanomq.tests` was already broken.

Leaf package with a reasonable build time, I suppose it is acceptable to tag it with `knownVulnerabilities`.

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>

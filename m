From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] ci/OWNERS: add jopejoe1 to /lib/licenses.nix
Date: Sat, 30 Aug 2025 13:10:56 +0000
Message-ID: <438617.patch.4bc55929324c@nixpkgs.nixlore.dev>
In-Reply-To: <438617@nixpkgs.nixlore.dev>
References: <438617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438617/commits/4bc55929324ceb0bfe2e2389cfad780ba607cb47
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So that i can check new licenses against spdx when they get added and
not at some later point in time like i currently do ~1 a year
---
 ci/OWNERS | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/ci/OWNERS b/ci/OWNERS
index 856ca93675ca..133517ed3a61 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -258,7 +258,7 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 /pkgs/applications/editors/jetbrains @edwtjo @leona-ya @theCapypara
 
 # Licenses
-/lib/licenses.nix @alyssais @emilazy
+/lib/licenses.nix @alyssais @emilazy @jopejoe1
 
 # Qt
 /pkgs/development/libraries/qt-5 @K900 @NickCao @SuperSandro2000 @ttuegel

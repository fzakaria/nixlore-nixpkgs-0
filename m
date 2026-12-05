From: "Giacomo Di Clerico" <giacomodiclerico@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teams/duxlabs: add MishowHD
Date: Sat, 05 Dec 2026 09:07:14 +0000
Message-ID: <597854.patch.32ef5550ff83@nixpkgs.nixlore.dev>
In-Reply-To: <597854@nixpkgs.nixlore.dev>
References: <597854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597854/commits/32ef5550ff8362e2abcb510c6138b34aab98c6df
X-GitHub-Login: MishowHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 82cb43f7cacd..e45a92156bb2 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -228,6 +228,7 @@ with lib.maintainers;
     members = [
       luckshiba
       marcusramberg
+      MishowHD
     ];
     scope = "Maintain Dux Shell and related packages and modules from Dux Labs.";
     shortName = "Dux Labs";

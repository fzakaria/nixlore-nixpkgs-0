From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teams/libretro: add iedame
Date: Sun, 01 Nov 2026 21:38:27 +0000
Message-ID: <581952.patch.99d9fae38847@nixpkgs.nixlore.dev>
In-Reply-To: <581952@nixpkgs.nixlore.dev>
References: <581952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581952/commits/99d9fae38847570763fe811a46c8c22454375fc5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit dc7bcf55474cd3bf029b636f098ed2b77a2102bb)
---
 maintainers/team-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 781afa57f317..4a7021e4dcb9 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -430,6 +430,7 @@ with lib.maintainers;
   libretro = {
     members = [
       aanderse
+      iedame
       igorcafe
       thiagokokada
     ];

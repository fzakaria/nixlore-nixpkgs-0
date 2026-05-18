From: "Igor Melo" <igoracmelo@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers/teams: add igorcafe to libretro
Date: Mon, 18 May 2026 19:30:08 +0000
Message-ID: <521680.patch.ddddc0114949@nixpkgs.nixlore.dev>
In-Reply-To: <521680@nixpkgs.nixlore.dev>
References: <521680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521680/commits/ddddc0114949b6591b1407162682cc38044fbe89
X-GitHub-Login: igorcafe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 7db072c80629..a62d6279a230 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -435,6 +435,7 @@ with lib.maintainers;
   libretro = {
     members = [
       aanderse
+      igorcafe
       thiagokokada
     ];
     scope = "Maintain Libretro, RetroArch and related packages.";

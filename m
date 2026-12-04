From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] maintainers/team-list: remove aanderse from acme
Date: Fri, 04 Dec 2026 21:39:21 +0000
Message-ID: <597674.patch.15ac91105bdd@nixpkgs.nixlore.dev>
In-Reply-To: <597674@nixpkgs.nixlore.dev>
References: <597674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597674/commits/15ac91105bdd1790918f1d1f0c425774c5117a03
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 82cb43f7cacd..8d70f0b67057 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -37,7 +37,6 @@ with lib.maintainers;
   # keep-sorted start case=no numeric=no block=yes newline_separated=yes
   acme = {
     members = [
-      aanderse
       arianvp
       emily
       m1cr0man

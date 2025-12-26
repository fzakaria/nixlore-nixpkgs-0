From: =?utf-8?q?Gabriel_N=C3=BCtzi?= <gabriel.nuetzi@sdsc.ethz.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: add `gabyx` to `gitlab` teams
Date: Fri, 26 Dec 2025 13:35:52 +0000
Message-ID: <474333.patch.649fbd076ff1@nixpkgs.nixlore.dev>
In-Reply-To: <474333@nixpkgs.nixlore.dev>
References: <474333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474333/commits/649fbd076ff16f11a144666df09ae1e03424f870
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 7b95a1030df9..28e9f0815a0c 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -422,6 +422,7 @@ with lib.maintainers;
 
   gitlab = {
     members = [
+      gabyx
       krav
       leona
       talyz

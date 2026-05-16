From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/22] teams/home-assistant: remove fabaff
Date: Sat, 16 May 2026 01:53:07 +0000
Message-ID: <520687.patch.3d0ced4f645a@nixpkgs.nixlore.dev>
In-Reply-To: <520687@nixpkgs.nixlore.dev>
References: <520687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520687/commits/3d0ced4f645a5f712218d408bee5c5664e825334
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No active participation in home-assistant.
---
 maintainers/team-list.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 9d228a66b7f2..7db072c80629 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -358,7 +358,6 @@ with lib.maintainers;
   home-assistant = {
     members = [
       dotlambda
-      fab
       hexa
     ];
     scope = "Maintain the Home Assistant ecosystem";

From: "Tan Siewert" <tan@siewert.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: remove sinuscosinustan
Date: Fri, 02 Jan 2026 21:21:12 +0000
Message-ID: <476373.patch.523dba6e4ff9@nixpkgs.nixlore.dev>
In-Reply-To: <476373@nixpkgs.nixlore.dev>
References: <476373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476373/commits/523dba6e4ff90de204c644e5ba404706c7c179d9
X-GitHub-Login: sinuscosinustan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove myself from the maintainers list as I do not have the time nor
energy to contribute to the NixOS project anymore.
---
 maintainers/maintainer-list.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a85a897ebb48..20c10b8422c0 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -26799,13 +26799,6 @@
     name = "Tomodachi94";
     keys = [ { fingerprint = "B208 D6E5 B8ED F47D 5687  627B 2E27 5F21 C4D5 54A3"; } ];
   };
-  tomsiewert = {
-    email = "tom@siewert.io";
-    matrix = "@tom:frickel.earth";
-    github = "sinuscosinustan";
-    githubId = 8794235;
-    name = "Tom Siewert";
-  };
   tomsmeets = {
     email = "tom.tsmeets@gmail.com";
     github = "TomSmeets";

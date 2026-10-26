From: "TheSast" <27977196+TheSast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add TheSast
Date: Mon, 26 Oct 2026 09:30:13 +0000
Message-ID: <579154.patch.09a78a635655@nixpkgs.nixlore.dev>
In-Reply-To: <579154@nixpkgs.nixlore.dev>
References: <579154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579154/commits/09a78a6356551bad0af41bf674ff7c6de07c0ead
X-GitHub-Login: TheSast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 53fc6e34051a..f7590a0f84fe 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -29536,6 +29536,14 @@
     githubId = 91203390;
     name = "Felix Kimmel";
   };
+  TheSast = {
+    name = "TheSast";
+    email = "thesast@proton.me";
+    github = "TheSast";
+    githubId = 27977196;
+    keys = [ { fingerprint = "DZvfhwo/xBZDj5cBKn5Dxruq4kbuum0nldjr7R8+9lQ"; } ];
+    matrix = "@thesast:matrix.org";
+  };
   thesn = {
     github = "thesn10";
     githubId = 38666407;

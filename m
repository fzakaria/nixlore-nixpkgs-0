From: "Wekuz" <wekuz@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add Wekuz
Date: Tue, 14 Apr 2026 12:44:30 +0000
Message-ID: <509954.patch.6cb1c5ef5445@nixpkgs.nixlore.dev>
In-Reply-To: <509954@nixpkgs.nixlore.dev>
References: <509954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509954/commits/6cb1c5ef5445fa4e71c18831dcd71dce9114d761
X-GitHub-Login: Wekuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 23cf0097e5d6..06767baed84d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -29465,6 +29465,14 @@
     github = "weitzj";
     githubId = 829277;
   };
+  Wekuz = {
+    name = "Wekuz";
+    github = "Wekuz";
+    githubId = 89638089;
+    email = "wekuz@duck.com";
+    matrix = "@wekuz:matrix.org";
+    keys = [ { fingerprint = "0CCE 1200 AB5E 7B05 9A22  B0D8 2E50 2F2A ABD3 2DF9"; } ];
+  };
   wellmannmathis = {
     email = "wellmannmathis@gmail.com";
     github = "MathisWellmann";

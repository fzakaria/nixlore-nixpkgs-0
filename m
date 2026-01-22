From: "Cassandra Comar" <cass@mountclare.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add cassandracomar
Date: Thu, 22 Jan 2026 14:23:34 +0000
Message-ID: <482695.patch.194ffa5b776f@nixpkgs.nixlore.dev>
In-Reply-To: <482695@nixpkgs.nixlore.dev>
References: <482695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482695/commits/194ffa5b776fa4d0dfd082d73f0513fe03327f87
X-GitHub-Login: cassandracomar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index fe3e6ed29f07..7d33317a86d9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4608,6 +4608,13 @@
     githubId = 53847249;
     name = "Casey Avila";
   };
+  cassandracomar = {
+    name = "Cassandra Comar";
+    github = "cassandracomar";
+    githubId = 320772;
+    email = "cass@mountclare.net";
+    keys = [ { fingerprint = "104E E74E 24A0 372B EAF5  5533 B019 18F7 7E04 AC99"; } ];
+  };
   castorNova2 = {
     email = "solemnsquire@gmail.com";
     github = "castorNova2";

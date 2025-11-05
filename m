From: "n3rdium" <n3rdium@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] maintainers: add n3rdium
Date: Wed, 05 Nov 2025 16:03:57 +0000
Message-ID: <458858.patch.f6663f8401f2@nixpkgs.nixlore.dev>
In-Reply-To: <458858@nixpkgs.nixlore.dev>
References: <458858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458858/commits/f6663f8401f24c2004261db435c7ae53f843e0e7
X-GitHub-Login: N3RDIUM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9b146e5363cf..757faa166534 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18190,6 +18190,12 @@
     matrix = "@neoney:matrix.org";
     keys = [ { fingerprint = "9E6A 25F2 C1F2 9D76 ED00  1932 1261 173A 01E1 0298"; } ];
   };
+  n3rdium = {
+    name = "n3rdium";
+    email = "n3rdium@n3rdium.dev";
+    github = "n3rdium";
+    githubId = 74598401;
+  };
   n8henrie = {
     name = "Nathan Henrie";
     email = "nate@n8henrie.com";

From: =?utf-8?q?Micha=C5=82_K=C5=82eczek?= <michal@kleczek.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add mkleczek
Date: Tue, 23 Dec 2025 17:40:54 +0000
Message-ID: <473630.patch.7c7eb4b1c7aa@nixpkgs.nixlore.dev>
In-Reply-To: <473630@nixpkgs.nixlore.dev>
References: <473630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473630/commits/7c7eb4b1c7aa333a1aa9ba6e1c32890646928113
X-GitHub-Login: mkleczek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 66913c487cf2..d65f6b360ab4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17465,6 +17465,12 @@
     name = "Maciej Krüger";
     keys = [ { fingerprint = "E90C BA34 55B3 6236 740C  038F 0D94 8CE1 9CF4 9C5F"; } ];
   };
+  mkleczek = {
+    name = "Michal Kleczek";
+    email = "michal@kleczek.org";
+    github = "mkleczek";
+    githubId = 11559480;
+  };
   mksafavi = {
     name = "MK Safavi";
     email = "mksafavi@gmail.com";

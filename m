From: "Philipp" <philipp@trsk.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add findus
Date: Wed, 24 Jun 2026 15:13:24 +0000
Message-ID: <534977.patch.2e948d71cbf2@nixpkgs.nixlore.dev>
In-Reply-To: <534977@nixpkgs.nixlore.dev>
References: <534977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534977/commits/2e948d71cbf2b02d5471681a11c1d015d2d237a6
X-GitHub-Login: findus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index aed6da3799c5..b6685c8731b7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9166,6 +9166,13 @@
     githubId = 41450706;
     name = "fin-w";
   };
+  findus = {
+    email = "findus-nix@trsk.cc";
+    github = "findus";
+    githubId = 7995019;
+    matrix = "@findus:stratum0.org";
+    name = "findus";
+  };
   fiona = {
     email = "mail@fiona.hamburg";
     github = "Fiona42069";

From: "Colm Murphy" <colmmurphy016@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add colm
Date: Mon, 27 Oct 2025 11:04:18 +0000
Message-ID: <456157.patch.3f9ee4dcf47a@nixpkgs.nixlore.dev>
In-Reply-To: <456157@nixpkgs.nixlore.dev>
References: <456157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456157/commits/3f9ee4dcf47a9c7882258ca1000828b89b607e80
X-GitHub-Login: colmmurphyxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 22b41192bc54..38a920dbd73d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5108,6 +5108,13 @@
     githubId = 244239;
     name = "Mauricio Collares";
   };
+  colm = {
+    email = "colmmurphy016@gmail.com";
+    github = "colmmurphyxyz";
+    githubId = 65133392;
+    name = "Colm Murphy";
+    keys = [ { fingerprint = "F644 8CF5 DE55 10D3 8885 8B26 C9C3 B039 526E 280C"; } ];
+  };
   coloquinte = {
     email = "gabriel.gouvine_nix@m4x.org";
     github = "Coloquinte";

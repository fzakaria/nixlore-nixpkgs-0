From: "lzutao" <taolzu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add tesuji
Date: Mon, 17 Nov 2025 14:46:19 +0000
Message-ID: <462592.patch.7cbf46dd1131@nixpkgs.nixlore.dev>
In-Reply-To: <462592@nixpkgs.nixlore.dev>
References: <462592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462592/commits/7cbf46dd113122bf8c80a589f21c09d3516ea481
X-GitHub-Login: tesuji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 20034eaa464f..4b316260d865 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -25814,6 +25814,12 @@
     githubId = 26417242;
     name = "Mikolaj Galkowski";
   };
+  tesuji = {
+    email = "taolzu@gmail.com";
+    github = "tesuji";
+    githubId = 15225902;
+    name = "Lzu Tao";
+  };
   TethysSvensson = {
     email = "freaken@freaken.dk";
     github = "TethysSvensson";

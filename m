From: "Sig Lange" <sig.lange@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add sigmonsays
Date: Mon, 21 Jul 2025 19:30:58 +0000
Message-ID: <427228.patch.58fcad83ec3b@nixpkgs.nixlore.dev>
In-Reply-To: <427228@nixpkgs.nixlore.dev>
References: <427228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427228/commits/58fcad83ec3bc229afa22c352c6914e845035a46
X-GitHub-Login: sigmonsays
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 84c9a040d1ae..48e493f4f355 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -23309,6 +23309,12 @@
     githubId = 28259;
     name = "Michael Witrant";
   };
+  sigmonsays = {
+    name = "sigmonsays";
+    email = "sigmonsays@picklerick.it";
+    github = "sigmonsays";
+    githubId = 123410;
+  };
   sikmir = {
     email = "sikmir@disroot.org";
     matrix = "@sikmir:matrix.org";

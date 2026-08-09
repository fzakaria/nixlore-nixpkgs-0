From: "Tyler" <Tyler@nilsonintegrations.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] adding self to maintainers list
Date: Sun, 09 Aug 2026 17:48:15 +0000
Message-ID: <550859.patch.8753c3c92db4@nixpkgs.nixlore.dev>
In-Reply-To: <550859@nixpkgs.nixlore.dev>
References: <550859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550859/commits/8753c3c92db4bfe3559e2092a52d0f67b480c53c
X-GitHub-Login: TylerNilson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8480a2f42314..8f52726d0ec6 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -29422,6 +29422,12 @@
     matrix = "@ty:tjll.net";
     name = "Tyler Langlois";
   };
+  TylerNilson = {
+    name = "Tyler Nilson";
+    email = "tyler@nilsonintegrations.ca";
+    github = "TylerNilson";
+    githubId = 184452187;
+  };
   tylervick = {
     email = "nix@tylervick.com";
     github = "tylervick";

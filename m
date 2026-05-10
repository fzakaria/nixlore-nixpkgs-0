From: "Miguel Landaeta" <miguel@miguel.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/69] maintainers: add nomadium
Date: Sun, 10 May 2026 23:10:04 +0000
Message-ID: <518877.patch.e8765a792686@nixpkgs.nixlore.dev>
In-Reply-To: <518877@nixpkgs.nixlore.dev>
References: <518877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518877/commits/e8765a792686e4558573f7895fbe616855618102
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5cfd1ccf8237..0ffe6c856183 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19906,6 +19906,12 @@
     name = "Alessio Caiazza";
     matrix = "@alessio:caiazza.info";
   };
+  nomadium = {
+    email = "miguel@miguel.cc";
+    github = "nomadium";
+    githubId = 79817;
+    name = "Miguel Landaeta";
+  };
   nomaterials = {
     email = "nomaterials@gmail.com";
     github = "no-materials";

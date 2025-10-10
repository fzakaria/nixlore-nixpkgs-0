From: "Peter Hansson" <peter.hansson17@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add lunkentuss
Date: Fri, 10 Oct 2025 21:29:35 +0000
Message-ID: <450805.patch.a93c73f86dcb@nixpkgs.nixlore.dev>
In-Reply-To: <450805@nixpkgs.nixlore.dev>
References: <450805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450805/commits/a93c73f86dcb9c347437736744c65f7c7cff096b
X-GitHub-Login: Lunkentuss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8480a2f42314..7eb60ef7100c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16865,6 +16865,13 @@
       }
     ];
   };
+  lunkentuss = {
+    email = "peter.hansson17@gmail.com";
+    matrix = "@lunkentuss:matrix.org";
+    github = "lunkentuss";
+    githubId = 9850798;
+    name = "Peter Hansson";
+  };
   LunNova = {
     email = "nixpkgs-maintainer@lunnova.dev";
     github = "LunNova";

From: "Kiran Rubin" <xor@vavakado.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add vavakado
Date: Sun, 14 Jun 2026 21:36:32 +0000
Message-ID: <531793.patch.14850de9f29b@nixpkgs.nixlore.dev>
In-Reply-To: <531793@nixpkgs.nixlore.dev>
References: <531793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531793/commits/14850de9f29b528ed59ccdfd8e0a7458d54c529a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a587521131a9f30f8a382720851bbf028ba91fb9)
---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index aa0f553c6a0b..d19ed9110811 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -28880,6 +28880,14 @@
     githubId = 110242808;
     name = "Vasilii Pustovoit";
   };
+  vavakado = {
+    email = "xor@vavakado.xyz";
+    github = "vavakado";
+    githubId = 80159210;
+    name = "Vladimir Rubin";
+    matrix = "@vavakado:imagisphe.re";
+    keys = [ { fingerprint = "A054 0374 CD37 2C71 FE6D  E0CF CAB7 4472 7F36 B524"; } ];
+  };
   vbgl = {
     email = "Vincent.Laporte@gmail.com";
     github = "vbgl";

From: "acmdf" <233685277+acmdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add acmdf
Date: Tue, 20 Oct 2026 13:17:48 +0000
Message-ID: <576394.patch.813cb824547e@nixpkgs.nixlore.dev>
In-Reply-To: <576394@nixpkgs.nixlore.dev>
References: <576394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576394/commits/813cb824547e6358d6eabfaf3d861a5390e806f6
X-GitHub-Login: acmdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 01c391bc4dc7..f7e5ce0a1578 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -573,6 +573,13 @@
     github = "acid-bong";
     githubId = 94849097;
   };
+  acmdf = {
+    name = "Fall";
+    email = "acmdf.fr@gmail.com";
+    github = "acmdf";
+    githubId = 233685277;
+    keys = [ { fingerprint = "2781 7348 CF9F 6403 D929  906E 78AB FA7C A88C ABE4"; } ];
+  };
   acowley = {
     email = "acowley@gmail.com";
     github = "acowley";

From: "fxai" <fxai@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add fxai
Date: Fri, 08 May 2026 09:59:40 +0000
Message-ID: <517998.patch.62ebbdb129bb@nixpkgs.nixlore.dev>
In-Reply-To: <517998@nixpkgs.nixlore.dev>
References: <517998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517998/commits/62ebbdb129bb48e969655bce9e3d5bd03680e8d8
X-GitHub-Login: fxai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 612d969dccb8..ac14a09261d1 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9473,6 +9473,11 @@
     name = "Faye Chun";
     keys = [ { fingerprint = "ACB8 DB1F E88D A908 6332  BDB1 5A71 B010 2FD7 3FC0"; } ];
   };
+  fxai = {
+    github = "fxai";
+    githubId = 44463990;
+    name = "fxai";
+  };
   fxfactorial = {
     email = "edgar.factorial@gmail.com";
     github = "fxfactorial";

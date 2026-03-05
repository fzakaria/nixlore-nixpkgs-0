From: "Hanabel M." <hanabel.mengistu@circleci.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Maintainer List
Date: Thu, 05 Mar 2026 16:48:27 +0000
Message-ID: <496937.patch.073fcae4fb38@nixpkgs.nixlore.dev>
In-Reply-To: <496937@nixpkgs.nixlore.dev>
References: <496937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496937/commits/073fcae4fb384966a509cf17a8b8fb39e01ad3c0
X-GitHub-Login: hanabel1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 736f08973fde..4f3cae95d838 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10236,6 +10236,11 @@
     githubId = 33062605;
     name = "Hannes Hattenbach";
   };
+  hanabelmengistu = {
+    name = "hanabel.mengistu@circleci.com";
+    github = "hanabel1";
+    githubId = 224660613;
+  };
   hansjoergschurr = {
     email = "commits@schurr.at";
     github = "hansjoergschurr";

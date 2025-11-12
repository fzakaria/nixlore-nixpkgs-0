From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/github-teams.json: Automated sync
Date: Wed, 12 Nov 2025 14:15:11 +0000
Message-ID: <460944.patch.1eeabbd734e4@nixpkgs.nixlore.dev>
In-Reply-To: <460944@nixpkgs.nixlore.dev>
References: <460944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460944/commits/1eeabbd734e4e2950001ea360b17133ddb399258
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 84efbe769b8f224ee901781c3ebda6007642c6f0)
---
 maintainers/github-teams.json | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/maintainers/github-teams.json b/maintainers/github-teams.json
index fc97e5225a83..ab5bb190c162 100644
--- a/maintainers/github-teams.json
+++ b/maintainers/github-teams.json
@@ -241,7 +241,6 @@
       "mirkolenz": 5160954,
       "mstone": 412508,
       "n8henrie": 1234956,
-      "niklaskorz": 590517,
       "ofalvai": 1694986,
       "pasqui23": 6931743,
       "prusnak": 42201,
@@ -665,6 +664,18 @@
     },
     "name": "neovim"
   },
+  "nim": {
+    "description": "Maintains the nim language and build tooling",
+    "id": 14913434,
+    "maintainers": {
+      "eclairevoyant": 848000
+    },
+    "members": {
+      "Eveeifyeve": 88671402,
+      "daylinmorgan": 47667941
+    },
+    "name": "nim"
+  },
   "nix-formatting": {
     "description": "Maintain the official Nix formatter and apply it to Nixpkgs: https://nixos.org/community/teams/formatting/",
     "id": 9676823,
@@ -676,8 +687,7 @@
       "0x4A6F": 9675338,
       "MattSturgeon": 5046562,
       "Sereja313": 112060595,
-      "dasJ": 4971975,
-      "piegamesde": 14054505
+      "dasJ": 4971975
     },
     "name": "nix-formatting"
   },

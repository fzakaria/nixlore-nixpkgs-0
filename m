From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kanidm: add herbetom to maintainers
Date: Tue, 17 Nov 2026 12:31:06 +0000
Message-ID: <589496.patch.828602afa54a@nixpkgs.nixlore.dev>
In-Reply-To: <589496@nixpkgs.nixlore.dev>
References: <589496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589496/commits/828602afa54a39377aa02968504dcf4fe67e77d3
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/kanidm.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
index 46f7e7892743..4abb89f3f6b9 100644
--- a/nixos/modules/services/security/kanidm.nix
+++ b/nixos/modules/services/security/kanidm.nix
@@ -1152,6 +1152,7 @@ in
     adamcstephens
     Flakebi
     oddlama
+    herbetom
   ];
   meta.buildDocsInSandbox = false;
 }

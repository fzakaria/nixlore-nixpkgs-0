From: "JordanDev-Foss" <jordandixon@jrips.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add jordandev-foss
Date: Tue, 15 Sep 2026 06:30:48 +0000
Message-ID: <563458.patch.1d170e75500f@nixpkgs.nixlore.dev>
In-Reply-To: <563458@nixpkgs.nixlore.dev>
References: <563458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563458/commits/1d170e75500f5e49d04433378a539b6dc5d2daff
X-GitHub-Login: JordanDev-Foss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d7b227d8b507..2ed849ce6467 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14016,6 +14016,11 @@
     githubId = 62706808;
     keys = [ { fingerprint = "9C7B 45CD CF53 B483 9BB8  000E C6E3 AECE B5E1 0B1E"; } ];
   };
+  jordandev-foss = {
+    name = "Jordan Dixon";
+    github = "JordanDev-Foss";
+    githubId = 193840132;
+  };
   jordanisaacs = {
     name = "Jordan Isaacs";
     email = "nix@jdisaacs.com";

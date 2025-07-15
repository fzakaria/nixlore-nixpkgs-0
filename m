From: "geodic" <th3geodic@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] maintainers: add geodic
Date: Tue, 15 Jul 2025 01:02:01 +0000
Message-ID: <425256.patch.990383a00eea@nixpkgs.nixlore.dev>
In-Reply-To: <425256@nixpkgs.nixlore.dev>
References: <425256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425256/commits/990383a00eea7ca96baf25f3687cd5e17b40143e
X-GitHub-Login: geodic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 005baf03646b..62ad2ddb4640 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9098,6 +9098,13 @@
     githubId = 6905586;
     keys = [ { fingerprint = "386E D1BF 848A BB4A 6B4A  3C45 FC83 907C 125B C2BC"; } ];
   };
+  geodic = {
+  	name = "geodic";
+  	email = "th3geodic@proton.me";
+  	matrix = "@geodic:matrix.org"
+  	github = "geodic";
+  	githubId = 64704703;
+  };
   geoffreyfrogeye = {
     name = "Geoffrey Frogeye";
     email = "geoffrey@frogeye.fr";

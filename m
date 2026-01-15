From: "chordtoll" <git@chordtoll.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add chordtoll
Date: Thu, 15 Jan 2026 22:45:25 +0000
Message-ID: <480501.patch.a3ea4cfd3439@nixpkgs.nixlore.dev>
In-Reply-To: <480501@nixpkgs.nixlore.dev>
References: <480501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480501/commits/a3ea4cfd3439008e6a91835487fa1af25114ac6d
X-GitHub-Login: chordtoll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 27ec72e63093..328cb633ce54 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4759,6 +4759,13 @@
     githubId = 803961;
     name = "Hurshal Patel";
   };
+  chordtoll = {
+    email = "nix@chordtoll.com";
+    name = "chordtoll";
+    github = "chordtoll";
+    githubId = 542193;
+    keys = [ { fingerprint = "A58D E7C6 C8DA F1F8 922E  4D2A 6F33 950B 4475 5770"; } ];
+  };
   chpatrick = {
     email = "chpatrick@gmail.com";
     github = "chpatrick";

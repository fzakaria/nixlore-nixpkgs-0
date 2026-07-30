From: "Emanuele \"Lele\" Calo" <emanuele.lele.calo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add eldios
Date: Thu, 30 Jul 2026 19:06:10 +0000
Message-ID: <547494.patch.3d2f845aaa7c@nixpkgs.nixlore.dev>
In-Reply-To: <547494@nixpkgs.nixlore.dev>
References: <547494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547494/commits/3d2f845aaa7c4269c5a37fe4c0c2216e3dc5b2c6
X-GitHub-Login: eldios
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e81839cf7775..e4fc925e79ee 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8045,6 +8045,13 @@
     githubId = 7494394;
     name = "Karim Elatov";
   };
+  eldios = {
+    email = "emanuele.lele.calo@gmail.com";
+    github = "eldios";
+    githubId = 483767;
+    name = "Emanuele 'Lele' Calo";
+    keys = [ { fingerprint = "AA6B C774 3F8F 9AD8 4BBA  15C7 2CCB F4B7 1EFF DD46"; } ];
+  };
   eleanor = {
     email = "dejan@proteansec.com";
     github = "proteansec";

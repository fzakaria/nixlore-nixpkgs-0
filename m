From: "Ketan Vijayvargiya" <vijayvar@amazon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add font44
Date: Tue, 22 Sep 2026 01:28:26 +0000
Message-ID: <565692.patch.181a21c7b74c@nixpkgs.nixlore.dev>
In-Reply-To: <565692@nixpkgs.nixlore.dev>
References: <565692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565692/commits/181a21c7b74c2f59fbcf10fa6888b5d8ac5d021e
X-GitHub-Login: font44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Kiro CLI (gpt-5.6-sol)
Assisted-by: Kiro CLI (claude-opus-5)
---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c119cb1a9c79..9eb8bd9c7662 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9686,6 +9686,12 @@
     name = "Fausto Núñez Alberro";
     keys = [ { fingerprint = "668E 01D1 B129 3F42 0A0F  933A C880 6451 94A2 D562"; } ];
   };
+  font44 = {
+    email = "hi@ketanvijayvargiya.com";
+    github = "font44";
+    githubId = 7019732;
+    name = "Ketan Vijayvargiya";
+  };
   fooker = {
     email = "fooker@lab.sh";
     github = "fooker";

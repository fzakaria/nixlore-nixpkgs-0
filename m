From: "Alex Volkov" <alex@paymos.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add paymos-dev
Date: Thu, 10 Dec 2026 17:00:28 +0000
Message-ID: <600421.patch.bd15c798eb31@nixpkgs.nixlore.dev>
In-Reply-To: <600421@nixpkgs.nixlore.dev>
References: <600421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600421/commits/bd15c798eb31fead6d97aab574e4cc4fcaabef63
X-GitHub-Login: paymos-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3c40525263db..2a03e84b6225 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -23378,6 +23378,12 @@
     githubId = 116740;
     name = "Paweł Pacana";
   };
+  paymos-dev = {
+    email = "alex@paymos.io";
+    github = "paymos-dev";
+    githubId = 289010789;
+    name = "Alex Volkov";
+  };
   pb- = {
     email = "pbaecher@gmail.com";
     github = "pb-";

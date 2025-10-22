From: "Max Genson" <accounts@maxgenson.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add backtail
Date: Wed, 22 Oct 2025 20:31:55 +0000
Message-ID: <454672.patch.486d6a6a0684@nixpkgs.nixlore.dev>
In-Reply-To: <454672@nixpkgs.nixlore.dev>
References: <454672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454672/commits/486d6a6a0684889e6cbca4b57dc400fe807f105f
X-GitHub-Login: backtail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index dd06cef1f75a..7f3124817865 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2753,6 +2753,12 @@
     githubId = 333807;
     name = "Pascal Bach";
   };
+  backtail = {
+    name = "Max Genson";
+    email = "mail@maxgenson.de";
+    github = "backtail";
+    githubId = 95583524;
+  };
   backuitist = {
     email = "biethb@gmail.com";
     github = "backuitist";

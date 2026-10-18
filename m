From: "Loong" <git@loongw.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] maintainers: add wangl-cc
Date: Sun, 18 Oct 2026 22:29:06 +0000
Message-ID: <575768.patch.a88c2e475d12@nixpkgs.nixlore.dev>
In-Reply-To: <575768@nixpkgs.nixlore.dev>
References: <575768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575768/commits/a88c2e475d12f2e4a8a34645622fa19c7a859768
X-GitHub-Login: wangl-cc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 35ace9fd6701..e6c014a5cde7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -31432,6 +31432,11 @@
     githubId = 158211;
     keys = [ { fingerprint = "82CB 91F4 F3E4 04A5 DAB2  78E8 8B99 1293 8FF2 1020"; } ];
   };
+  wangl-cc = {
+    name = "Loong";
+    github = "wangl-cc";
+    githubId = 40141251;
+  };
   wariuccio = {
     name = "Wariuccio";
     github = "wariuccio";

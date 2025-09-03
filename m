From: "Ratakor" <ratakor@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: add ratakor
Date: Wed, 03 Sep 2025 13:40:09 +0000
Message-ID: <439859.patch.ffaa700c6306@nixpkgs.nixlore.dev>
In-Reply-To: <439859@nixpkgs.nixlore.dev>
References: <439859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439859/commits/ffaa700c630686deea074b1f89a49cb7e094216f
X-GitHub-Login: Ratakor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a46d85828993..23a3287c8cee 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -21325,6 +21325,13 @@
     githubId = 23345803;
     name = "Szymon Scholz";
   };
+  ratakor = {
+    name = "Ratakor";
+    github = "ratakor";
+    githubId = 45130910;
+    email = "ratakor@disroot.org";
+    keys = [ { fingerprint = "B60F 8F80 D6CD C5D2 58CF  14C3 241B 1CBE 567B 287E"; } ];
+  };
   ratcornu = {
     email = "ratcornu+programmation@skaven.org";
     github = "RatCornu";

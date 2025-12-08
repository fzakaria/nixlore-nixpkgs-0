From: "YongDo-Hyun" <froster12@naver.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] maintainers: add yongdohyun
Date: Mon, 08 Dec 2025 20:01:29 +0000
Message-ID: <469082.patch.496096ddad99@nixpkgs.nixlore.dev>
In-Reply-To: <469082@nixpkgs.nixlore.dev>
References: <469082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469082/commits/496096ddad993e8f36dda6726c4fe52a11b45f6d
X-GitHub-Login: YongDo-Hyun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0f38c26aea14..57d99257f6d8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -28869,6 +28869,15 @@
       { fingerprint = "D2A8 A906 ACA7 B6D6 575E 9A2F 3A49 5054 6EA6 9E5C"; }
     ];
   };
+  yongdohyun = {
+    name = "Yong Do-Hyun";
+    email = "froster12@naver.com";
+    github = "YongDo-Hyun";
+    githubId = 97219311;
+    keys = [
+      { fingerprint = "FB56 5272 D5AE 8B57 463D A965 E49B 53C9 18C3 39A6"; }
+    ];
+  };
   yorickvp = {
     email = "yorickvanpelt@gmail.com";
     matrix = "@yorickvp:matrix.org";

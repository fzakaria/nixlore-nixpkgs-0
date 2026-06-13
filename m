From: "Kirill Samoylenkov" <geekiot@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add geekiot-hub
Date: Sat, 13 Jun 2026 14:54:08 +0000
Message-ID: <531390.patch.203921403f2a@nixpkgs.nixlore.dev>
In-Reply-To: <531390@nixpkgs.nixlore.dev>
References: <531390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531390/commits/203921403f2aecf7a25c65f6286afeb6e42ebe46
X-GitHub-Login: geekiot-hub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index af1716eac6d9..e749a5bea31c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9993,6 +9993,13 @@
     githubId = 34658064;
     name = "Grace Dinh";
   };
+  geekiot-hub = {
+    email = "geekiot@proton.me";
+    github = "geekiot-hub";
+    githubId = 227938479;
+    name = "Kirill Samoylenkov";
+    keys = [ { fingerprint = "955B 97C5 78A3 DF03 D818  25EB 8E40 5DD2 CF84 CCE0"; } ];
+  };
   genga898 = {
     email = "genga898@gmail.com";
     github = "genga898";

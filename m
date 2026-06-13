From: "Kirill Samoylenkov" <geekiot@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add geekiot-hub
Date: Sat, 13 Jun 2026 14:48:37 +0000
Message-ID: <531388.patch.8802e8278461@nixpkgs.nixlore.dev>
In-Reply-To: <531388@nixpkgs.nixlore.dev>
References: <531388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531388/commits/8802e8278461c13d4c0f8562563de03d9ddb6417
X-GitHub-Login: geekiot-hub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 98a3cbacd816..2e264e03ab14 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9770,6 +9770,13 @@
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

From: "millia ampora" <198710911+dappermint@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add dappermint
Date: Sat, 01 Aug 2026 23:58:51 +0000
Message-ID: <548266.patch.db2812a771cd@nixpkgs.nixlore.dev>
In-Reply-To: <548266@nixpkgs.nixlore.dev>
References: <548266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548266/commits/db2812a771cdafab82fb9720d34f47301cdbc015
X-GitHub-Login: dappermint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2a041719c32e..e37edd467dc3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6288,6 +6288,11 @@
     githubId = 28959268;
     keys = [ { fingerprint = "4779 D1D5 3C97 2EAE 34A5  ED3D D8AF C4BF 0567 0F9D"; } ];
   };
+  dappermint = {
+    github = "dappermint";
+    githubId = 198710911;
+    name = "millia ampora";
+  };
   dariof4 = {
     name = "dariof4";
     email = "dazedtank@gmail.com";

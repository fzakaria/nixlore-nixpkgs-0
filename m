From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] zls: add jmbaur as maintainer
Date: Sun, 31 Aug 2025 10:34:14 +0000
Message-ID: <438854.patch.e6ff273e6926@nixpkgs.nixlore.dev>
In-Reply-To: <438854@nixpkgs.nixlore.dev>
References: <438854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438854/commits/e6ff273e692674c3e9e078f1f1200f2eca4df63a
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/zls/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/zls/default.nix b/pkgs/development/tools/zls/default.nix
index 868830f66945..235375a22599 100644
--- a/pkgs/development/tools/zls/default.nix
+++ b/pkgs/development/tools/zls/default.nix
@@ -21,6 +21,7 @@ let
         figsoda
         moni
         _0x5a4
+        jmbaur
       ];
       platforms = lib.platforms.unix;
     };

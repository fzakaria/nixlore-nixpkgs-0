From: "ximimoments" <valentinomartinezferreira456@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] katifetch: init 13.1 package
Date: Sat, 07 Mar 2026 23:57:19 +0000
Message-ID: <497735.patch.68bc273a1461@nixpkgs.nixlore.dev>
In-Reply-To: <497735@nixpkgs.nixlore.dev>
References: <497735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497735/commits/68bc273a146196396ad533b0f5b4c8cfd68a503a
X-GitHub-Login: ximimoments
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/katifetch/default.nix | 1 +
 1 file changed, 1 insertion(+)
 create mode 100644 pkgs/by-name/ka/katifetch/default.nix

diff --git a/pkgs/by-name/ka/katifetch/default.nix b/pkgs/by-name/ka/katifetch/default.nix
new file mode 100644
index 000000000000..32d035465bd5
--- /dev/null
+++ b/pkgs/by-name/ka/katifetch/default.nix
@@ -0,0 +1 @@
+(import ./package.nix)

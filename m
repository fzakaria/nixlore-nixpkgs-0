From: "Graham Bennett" <graham@grahambennett.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fixup! python3Packages.python-rako-2025: init at 0.4.4
Date: Sun, 07 Sep 2025 12:39:25 +0000
Message-ID: <440921.patch.621a352b6f34@nixpkgs.nixlore.dev>
In-Reply-To: <440921@nixpkgs.nixlore.dev>
References: <440921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440921/commits/621a352b6f34e8834f7436625380f9c1f9aedd81
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-rako-2025/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-rako-2025/default.nix b/pkgs/development/python-modules/python-rako-2025/default.nix
index 87508e482955..b0d4174f23f0 100644
--- a/pkgs/development/python-modules/python-rako-2025/default.nix
+++ b/pkgs/development/python-modules/python-rako-2025/default.nix
@@ -39,4 +39,4 @@ buildPythonPackage rec {
     license = licenses.mit;
     maintainers = with maintainers; [ ];
   };
-}
\ No newline at end of file
+}

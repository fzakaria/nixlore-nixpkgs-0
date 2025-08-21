From: "ktechmidas" <daniel@ktechmidas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] fix: typo
Date: Thu, 21 Aug 2025 07:44:34 +0000
Message-ID: <435503.patch.1e983c3b5575@nixpkgs.nixlore.dev>
In-Reply-To: <435503@nixpkgs.nixlore.dev>
References: <435503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435503/commits/1e983c3b557528ba46465473830df4616f9603da
X-GitHub-Login: ktechmidas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/dashcore/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/blockchains/dashcore/default.nix b/pkgs/applications/blockchains/dashcore/default.nix
index 66ac8dd1e37f..4faad24cc502 100644
--- a/pkgs/applications/blockchains/dashcore/default.nix
+++ b/pkgs/applications/blockchains/dashcore/default.nix
@@ -6,7 +6,7 @@
 , boost
 , libevent
 , db48
-, autoSignDarwinBinariesHook,
+, autoSignDarwinBinariesHook
 , sqlite
 , zeromq
 , zlib

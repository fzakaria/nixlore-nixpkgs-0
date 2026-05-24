From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/85] xzar: nexa
Date: Sun, 24 May 2026 16:40:38 +0000
Message-ID: <523674.patch.daf034674f1b@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/daf034674f1bf62948b35d3c9221e42f9ec0413b
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 xzar.sh | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/xzar.sh b/xzar.sh
index 8dac09e37350..6daf3a49bc1e 100644
--- a/xzar.sh
+++ b/xzar.sh
@@ -24,3 +24,5 @@ build nix
 upload nix
 build mcporter
 upload mcporter
+build nexa
+upload nexa

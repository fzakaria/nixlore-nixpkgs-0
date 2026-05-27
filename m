From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] .git-blame-ignore-revs: add gnomeExtensions update-extenions.py format with ruff
Date: Wed, 27 May 2026 05:47:11 +0000
Message-ID: <524696.patch.a558afdf93b9@nixpkgs.nixlore.dev>
In-Reply-To: <524696@nixpkgs.nixlore.dev>
References: <524696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524696/commits/a558afdf93b9e236805e3c08206d11bb5d1ad7cc
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .git-blame-ignore-revs | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index 8139f3fb6d84..19b477f923ca 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -148,6 +148,9 @@ acd0e3898feb321cb9a71a0fd376f1157d0f4553
 # azure-cli: move to by-name, nixfmt #325950
 96cd538b68bd1d0a0a37979356d669abbba32ebc
 
+# gnomeExtensions: update-extensions.py: format with ruff (#524696)
+4a4a6b9e398845e186d502440fa5477b68b2c947
+
 # poptracker: format with nixfmt-rfc-style (#326697)
 ff5c8f6cc3d1f2e017e86d50965c14b71f00567b
 

From: "s0ssh" <me@s0s.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] maintainers: add s0ssh
Date: Sun, 24 Aug 2025 18:37:25 +0000
Message-ID: <436544.patch.b30d6b1030f2@nixpkgs.nixlore.dev>
In-Reply-To: <436544@nixpkgs.nixlore.dev>
References: <436544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436544/commits/b30d6b1030f2c80c91c991aeaf13377af53f10e9
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit feb7fb167804cb9378a1ac67d674c806e3636437)
---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1e96d75e1aeb..912d2a762e84 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -21792,6 +21792,13 @@
     github = "s0me1newithhand7s";
     githubId = 117505144;
   };
+  s0ssh = {
+	name = "s0ssh";
+	email = "me@s0s.sh";
+	github = "s0ssh";
+	githubId = 168315776;
+	keys = [ { fingerprint = "1D34 4976 77AD 462C CA9F  D5F1 FF16 29B1 3E89 9C1A"; } ];
+  };
   s1341 = {
     email = "s1341@shmarya.net";
     matrix = "@s1341:matrix.org";

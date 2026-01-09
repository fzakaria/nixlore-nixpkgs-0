From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] maintainers: add guildedthorn
Date: Fri, 09 Jan 2026 13:31:01 +0000
Message-ID: <478413.patch.f8a082b6af73@nixpkgs.nixlore.dev>
In-Reply-To: <478413@nixpkgs.nixlore.dev>
References: <478413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478413/commits/f8a082b6af736e2691db31e98514c1e18181d784
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 700be9716f53..ef660ea0906a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9994,6 +9994,13 @@
     githubId = 9705357;
     name = "Guillaume Bouchard";
   };
+  guildedthorn = {
+    name = "Jamie Duddleston";
+    email = "admin@guildedthorn.com";
+    github = "GuildedThorn";
+    githubId = 34840091;
+    keys = [ { fingerprint = "3E2A D2D2 A175 671C 2924  D74E CDDB 953C D893 FC5C"; } ];
+  };
   guilhermenl = {
     email = "acc.guilhermenl@gmail.com";
     github = "guilherme-n-l";

From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cassandra: 4.1.8 -> 4.1.12
Date: Sun, 18 Oct 2026 11:53:34 +0000
Message-ID: <575580.patch.c41d091607e0@nixpkgs.nixlore.dev>
In-Reply-To: <575580@nixpkgs.nixlore.dev>
References: <575580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575580/commits/c41d091607e029a1da71628f8813ec059e179a0c
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/apache/cassandra/blob/cassandra-4.1.12/CHANGES.txt

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/servers/nosql/cassandra/4.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nosql/cassandra/4.json b/pkgs/servers/nosql/cassandra/4.json
index adff55e01ad1..c93971ea85b7 100644
--- a/pkgs/servers/nosql/cassandra/4.json
+++ b/pkgs/servers/nosql/cassandra/4.json
@@ -1,4 +1,4 @@
 {
-  "version": "4.1.8",
-  "sha256": "sha256-jsMCNuHxTzPki3lYQ5QiRw+Y8JtVJ+8FyAfeQpf4lyE="
+  "version": "4.1.12",
+  "sha256": "sha256-hymngdKieg0nGLxUreU2UmbEM0wJJG41XuUQalR0oWY="
 }

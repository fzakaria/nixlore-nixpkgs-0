From: "Robert Medeiros" <robert@crimeminister.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/doc/rl-2611: add programs.sema
Date: Wed, 18 Nov 2026 22:26:25 +0000
Message-ID: <590123.patch.bebfcef7563e@nixpkgs.nixlore.dev>
In-Reply-To: <590123@nixpkgs.nixlore.dev>
References: <590123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590123/commits/bebfcef7563ef6f534f8459ab6c92b7807cc67c6
X-GitHub-Login: crimeminister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity CLI (Gemini 4 Hydrogen)
---
 nixos/doc/manual/release-notes/rl-2611.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 1b7f1704454f..f8fbcbbb5c21 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -135,6 +135,8 @@
 
 - [CastSponsorSkip](https://github.com/gabe565/CastSponsorSkip/), skips YouTube sponsorships (and sometimes ads) on all local Google Cast devices.
 
+- [Sema](https://sema-lang.com), a Lisp dialect with first-class LLM primitives. Available as [programs.sema](#opt-programs.sema.enable) and [services.sema-notebook](#opt-services.sema-notebook.enable).
+
 - [MinusPod](https://github.com/ttlequals0/MinusPod), a self-hosted server that removes ads from podcasts before you ever hit play. Available as [services.minuspod](#opt-services.minuspod.enable).
 
 - [Stump](https://www.stumpapp.dev/), a free and open source comics, manga and digital book server with OPDS support. Available as [services.stump](#opt-services.stump.enable).

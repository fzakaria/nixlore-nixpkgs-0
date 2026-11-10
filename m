From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/doc/rl-2611: mention Nix 2.35
Date: Tue, 10 Nov 2026 15:38:32 +0000
Message-ID: <586188.patch.7242844108b0@nixpkgs.nixlore.dev>
In-Reply-To: <586188@nixpkgs.nixlore.dev>
References: <586188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586188/commits/7242844108b006e56635f64080fd045d8ed7c5e2
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2611.section.md | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 141327a86ecb..0b3971abddba 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -18,6 +18,9 @@
   +nixpkgs.url = "https://channels.nixos.org/nixos-26.05/nixexprs.tar.zst";
   ```
 
+- Nix was updated to 2.35, which brings a lot of improvements and fixes. See the release notes for
+  [2.35](https://nix.dev/manual/nix/latest/release-notes/rl-2.35).
+
 - GNOME has been updated to version 51. Refer to the [GNOME release notes](https://release.gnome.org/51/) for more details.
 
 - `sing-box` now supports NaïveProxy outbounds.

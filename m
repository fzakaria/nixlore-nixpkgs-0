From: "shgew" <shgew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] net-news-wire: 6.2 -> 7.0.5
Date: Fri, 30 Jan 2026 16:29:57 +0000
Message-ID: <485395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485395
X-GitHub-Login: shgew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Ranchero-Software/NetNewsWire/releases/tag/mac-7.0.5

Updates NetNewsWire to 7.0.5 and makes the patch semantic version component optional to fix the update script.

Adds backward incompatibility note: v7 requires macOS 15 (Sequoia) or newer, previously macOS 13+.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/485395
base-commit: 212df2b6d324b3913692b1dff40feb9c507a6257

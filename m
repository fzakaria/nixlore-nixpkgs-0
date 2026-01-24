From: "ToRRent1812" <ToRRent1812@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Replace deprecated obs-studio-plugins.obs-vertical-canvas and obs-studio-plugins.obs-aitum-multistream with aitum-stream-suite
Date: Sat, 24 Jan 2026 21:19:51 +0000
Message-ID: <483468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483468
X-GitHub-Login: ToRRent1812
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aitum multistream and vertical plugin will no longer receive updates as they baked them in into new [stream suite plugin](https://github.com/Aitum/obs-aitum-stream-suite).
In near future, the old plugins might no longer work on next obs studio releases.

Consider replacing them with stream suite in nix repos.

Tagging maintainers: @flexiondotorg @jonhermansen

Thank You in advance.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/483468

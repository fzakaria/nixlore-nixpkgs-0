From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: COSMIC - Wallpaper page in `cosmic-settings` is black
Date: Sat, 11 Apr 2026 03:52:21 +0000
Message-ID: <508831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508831
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the `cosmic-settings` app, under the wallpaper page, the wallpaper appears black. This is consistent with the Fedora 43 ISO of their COSMIC spin that I tested (aarch64-linux). But upstream COSMIC (Pop!_OS ISO) doesn't have this quirk. It correctly shows the background wallpaper.

Look into what's going on here.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/508831

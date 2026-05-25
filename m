From: "agowa" <agowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wine64: aarch64-darwin build?
Date: Mon, 25 May 2026 22:33:31 +0000
Message-ID: <524221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524221
X-GitHub-Login: agowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

this may be a bit too early but I haven't seen another ticket for this, so I just wanted to go ahead and open this to track things.

Would it be possible to provide aarch64-darwin builds for wine64?
I've seen there is at least an aarch64-linux build in unstable but the upstream documentation is almost two years out of date, so not sure what the current state is ( https://gitlab.winehq.org/wine/wine/-/wikis/ARM64 ).

This build is also getting a bit more and more important because of the pending Rosetta 2 deprecation: https://support.apple.com/en-gb/102527?cid=mc-ols-rosetta-article_102527-macos_finder-52526201

/cc @avnik @bendlas @jmc-figueira @kira-bruneau @7c6f434c @reckenrode

---
GitHub: https://github.com/NixOS/nixpkgs/issues/524221

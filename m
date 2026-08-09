From: "whananaki" <whananaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update widevine-cdm aarch64 version to use official aarch64 Linux binary now that Google Chrome officially supports aarch64 Linux
Date: Sun, 09 Aug 2026 23:14:23 +0000
Message-ID: <550933.c5234346728@nixpkgs.nixlore.dev>
In-Reply-To: <550933@nixpkgs.nixlore.dev>
References: <550933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550933#issuecomment-5234346728
X-GitHub-Login: whananaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the URL used by the update-x86_64.py script that appears to be from Mozilla does not yet contain a link to a Linux aarch64 version of widevine: https://raw.githubusercontent.com/mozilla-firefox/firefox/refs/heads/main/toolkit/content/gmp-sources/widevinecdm.json

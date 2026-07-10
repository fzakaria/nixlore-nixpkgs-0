From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixos-rebuild-ng (aarch64-darwin)
Date: Fri, 10 Jul 2026 15:50:39 +0000
Message-ID: <539644.c4937075731@nixpkgs.nixlore.dev>
In-Reply-To: <539644@nixpkgs.nixlore.dev>
References: <539644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539644#issuecomment-4937075731
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, looks like some macos wonkiness (drives me nuts) is responsible for the latest failure. After a reboot your PR works (but I confirmed that the original failure is still present). Thanks!

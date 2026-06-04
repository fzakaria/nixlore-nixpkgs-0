From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-desktop: Broken authentication since 3.5.xx
Date: Thu, 04 Jun 2026 19:03:33 +0000
Message-ID: <524797.c4625252291@nixpkgs.nixlore.dev>
In-Reply-To: <524797@nixpkgs.nixlore.dev>
References: <524797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524797#issuecomment-4625252291
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I know. The backport isn't in the channel yet, not a lot we could do but wait a couple days. Check https://status.nixos.org/ to find out if a channel got bumped recently. I've merged the backport to 26.05 just today, so it may take some time.

Edit: oh also https://nixpk.gs/pr-tracker.html?pr=527690

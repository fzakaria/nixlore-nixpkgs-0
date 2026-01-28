From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/display-managers: enable displayManager when generic DM is enabled, not X11
Date: Wed, 28 Jan 2026 10:38:37 +0000
Message-ID: <484678.c3810506865@nixpkgs.nixlore.dev>
In-Reply-To: <484678@nixpkgs.nixlore.dev>
References: <484678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484678#issuecomment-3810506865
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, there is `nixosTests.startx`. I can confirm it has been broken and now fixed by this PR.

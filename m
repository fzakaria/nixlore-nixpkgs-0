From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixVersions.stable: nix_2_34 -> nix_2_35
Date: Tue, 10 Nov 2026 15:41:14 +0000
Message-ID: <586188.c6771767965@nixpkgs.nixlore.dev>
In-Reply-To: <586188@nixpkgs.nixlore.dev>
References: <586188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586188#issuecomment-6771767965
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update documentation should be updated (😅) - the reason we can go to master is that now thanks to @roberth nix updates don't rebuild all nixos tests.

@Scrumplex did give a green light seeing how these changes are now pretty cheap. Worst case we can just roll back.

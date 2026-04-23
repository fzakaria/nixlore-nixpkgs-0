From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui-beta: 8.12.0-11.BETA -> 8.12.12-43.BETA
Date: Thu, 23 Apr 2026 17:35:24 +0000
Message-ID: <512844.c4306485382@nixpkgs.nixlore.dev>
In-Reply-To: <512844@nixpkgs.nixlore.dev>
References: <512844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512844#issuecomment-4306485382
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd rather put this package out of its misery.
We follow upstream's stable channel already a few days behind due to the cadence of @r-ryantm.

For some reason the CI runner doesn't visit -beta as often.
Compare [-beta](https://nixpkgs-update-logs.nix-community.org/_1password-gui-beta/) logs to [-stable](https://nixpkgs-update-logs.nix-community.org/_1password-gui)

@khaneliman what do you think?

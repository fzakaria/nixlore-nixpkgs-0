From: "tbertels" <tbertels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamcontroller: Add updateScript
Date: Wed, 14 Jan 2026 09:14:23 +0000
Message-ID: <479718.c3748554968@nixpkgs.nixlore.dev>
In-Reply-To: <479718@nixpkgs.nixlore.dev>
References: <479718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479718#issuecomment-3748554968
X-GitHub-Login: tbertels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tested locally with `nix run github:nix-community/nixpkgs-update -- update "streamcontroller 1.5.0-beta.12 1.5.0-beta.13"` and it works fine. Package also builds. Thanks!

You're welcome!

> > I don't think that the version [1.5.0-beta.13](https://github.com/StreamController/StreamController/releases/tag/1.5.0-beta.13) will be detected, but the next one should.
> 
> Not sure, but my impression is that the bot checks for update every 7 days or so so it would probably be picked up automatically

Nice!

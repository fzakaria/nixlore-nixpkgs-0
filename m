From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vlc: init module
Date: Sun, 01 Nov 2026 17:41:58 +0000
Message-ID: <554009.c6561533660@nixpkgs.nixlore.dev>
In-Reply-To: <554009@nixpkgs.nixlore.dev>
References: <554009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554009#issuecomment-6561533660
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SandaruKasa Hm... Seems to have had a lot of discussion, and although not that controversial anymore, I'm not comfortable merging it especially this close to the 26.11 release. Hopefully someone more "senior" will take a look at it eventually :sweat_smile: 

All the controversial parts have been removed. The PR has been severely trimmed down to only leave the most uncontroversial parts, even the default behavior is to not change anything. All of that was done to get _at least something_ merged, so that further functionality can be added in following PRs.

However, it still got stuck in apathetic purgatory of the nixpkgs' review system where there is not a single person to have a final say on things, so stuff gets stuck in perpetual cycles of people leaving the agency to others.

I'm just afraid that this "eventually" will never come. Even posting this PR multiple times to the ad-hoc Discussions thread for reviewed PRs awaiting merge didn't help. I simply see no other option (aside from annoying people with commiter rights) to get this unstuck. Sad, but seems to be the best option I have under the current system.

From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reaper-sws-extension: 2.14.0.3 -> 2.14.0.7
Date: Mon, 06 Oct 2025 21:17:48 +0000
Message-ID: <449183.r3307379242@nixpkgs.nixlore.dev>
In-Reply-To: <449183@nixpkgs.nixlore.dev>
References: <449183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449183#pullrequestreview-3307379242
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I _think_ these hashes are right now, but looks like the installPhase might be broken on darwin for some reason. Not sure how it didn't get caught before but I need to poke at that too. Should just be moving files around, not sure what I'm not seeing here.

From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: nftables
Date: Sun, 01 Feb 2026 11:10:08 +0000
Message-ID: <478048.c3830890646@nixpkgs.nixlore.dev>
In-Reply-To: <478048@nixpkgs.nixlore.dev>
References: <478048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478048#issuecomment-3830890646
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since nftables is part of the minimal iso runtime it would be good to get the change in relatively quickly.

Looking at https://netfilter.org/news.html my guess would be we can expect a next upstream release around april/may. I think it might be interesting to pull in the patch to nixpkgs earlier and validate the change, assuming @Izorkin has no objections.

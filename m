From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-26.11] nixos/phpfpm: more aggressive hardening
Date: Wed, 25 Nov 2026 00:48:05 +0000
Message-ID: <592746.c7148889365@nixpkgs.nixlore.dev>
In-Reply-To: <592746@nixpkgs.nixlore.dev>
References: <592746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592746#issuecomment-7148889365
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not a blocker by any means... but i promise you this will break a bunch of stuff for people outside of tree :man_shrugging: makes me think we should consider applying hardening in the systems we host in tree... but i'm not willing to do any of that work, so i wouldn't expect you to either

overall... of course this is a good change, it is just that we should acknowledge it comes with a cost... a bit disappointed this is just happening now, past the 11th hour

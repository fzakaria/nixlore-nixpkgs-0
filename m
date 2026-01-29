From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mpd: allow to explicitly close firewall without a warning
Date: Thu, 29 Jan 2026 11:36:09 +0000
Message-ID: <484995.c3817105229@nixpkgs.nixlore.dev>
In-Reply-To: <484995@nixpkgs.nixlore.dev>
References: <484995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484995#issuecomment-3817105229
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Could you please test this with your config, I really want to make sure it works for you with those non-trivial network interfaces.
> 
> I tested it with an ipv6 `bind_to_address`.

Just out of curiosity, with `bind_to_address = "::"`?

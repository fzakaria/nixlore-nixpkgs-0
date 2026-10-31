From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nordvpn: add meshnet support
Date: Sat, 31 Oct 2026 09:40:29 +0000
Message-ID: <576413.r5722210894@nixpkgs.nixlore.dev>
In-Reply-To: <576413@nixpkgs.nixlore.dev>
References: <576413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576413#pullrequestreview-5722210894
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

VM test passes with this PR's nordvpn files on nixpkgs-unstable 885ba4d0. Live-tested at 273e920d; the only functional change since is the socket ordering fix from #580056.

Reviewed-by: novalkun <novalkun@users.noreply.github.com>

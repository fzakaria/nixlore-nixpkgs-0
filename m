From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh{,_hpn,_gssapi}: use PAM_RHOST patch from fedora
Date: Tue, 05 Aug 2025 17:44:37 +0000
Message-ID: <430737.c3156047356@nixpkgs.nixlore.dev>
In-Reply-To: <430737@nixpkgs.nixlore.dev>
References: <430737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430737#issuecomment-3156047356
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unlike @emilazy, I don't have a problem in principle with making these sorts of changes if the quality-of-life adjustment is high enough. The massive slowdown noted might meet my bar.

That said, the upstream situation is quite sad if something like this isn't getting a firm Nay or Yay while also being shipped in a major distro like Fedora.

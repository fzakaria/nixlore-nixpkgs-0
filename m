From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nordvpn: add meshnet support
Date: Sun, 04 Oct 2026 01:06:52 +0000
Message-ID: <564752.rc4175626724@nixpkgs.nixlore.dev>
In-Reply-To: <564752.rc4175182796@nixpkgs.nixlore.dev>
References: <564752@nixpkgs.nixlore.dev> <564752.rc4175182796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564752#discussion_r4175626724
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/hosts-readonly.patch b/pkgs/by-name/no/nordvpn/hosts-readonly.patch

Looked into it — nordvpn-linux's external PRs mostly seem to sit unreviewed (e.g. the open NixOS support request, #355, has been open since April 2024 with no action), so I'm not confident this gets merged upstream. Will try open a PR there.
https://github.com/NordSecurity/nordvpn-linux/pull/1835

From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpd-notification: 0.9.3 -> 0.9.4
Date: Mon, 07 Dec 2026 21:50:19 +0000
Message-ID: <598773.r6230238534@nixpkgs.nixlore.dev>
In-Reply-To: <598773@nixpkgs.nixlore.dev>
References: <598773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598773#pullrequestreview-6230238534
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The systemd units are now installed by the makefile? Can we drop the custom installPhase.

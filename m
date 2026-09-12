From: "TheRedstoneDEV-DE" <TheRedstoneDEV-DE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drumkv1: 1.4.2 -> 1.4.3
Date: Sat, 12 Sep 2026 12:21:55 +0000
Message-ID: <559126.c5645851949@nixpkgs.nixlore.dev>
In-Reply-To: <559126@nixpkgs.nixlore.dev>
References: <559126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559126#issuecomment-5645851949
X-GitHub-Login: TheRedstoneDEV-DE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well it actually came back to me, I built it based off the wrong reference to nixpkgs. Now everything works as intended.

Tests (both in standalone and plugin format):
- [x] Audio Output
- [x] GUI

LGTM

@NixOS/nixpkgs-merge-bot merge

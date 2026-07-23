From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iocaine: 2.5.1 -> 3.5.1; nixos/iocaine: init module
Date: Thu, 23 Jul 2026 21:05:43 +0000
Message-ID: <527821.c5063427180@nixpkgs.nixlore.dev>
In-Reply-To: <527821@nixpkgs.nixlore.dev>
References: <527821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527821#issuecomment-5063427180
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also would love some help from someone both with:
- making the tests work in an nspawn container (issue outlined [here](https://github.com/NixOS/nixpkgs/pull/527821#discussion_r3516799507))
- changing the caddy and nginx dependencies on iocaine to soft ones, as suggested by @mweinelt in https://github.com/NixOS/nixpkgs/pull/527821#discussion_r3516781620 (I have no experience with nginx, might take on caddy in a while)

From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.systems: warn on usage of mingw aliases
Date: Wed, 18 Nov 2026 10:22:05 +0000
Message-ID: <506402.c6975699300@nixpkgs.nixlore.dev>
In-Reply-To: <506402@nixpkgs.nixlore.dev>
References: <506402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506402#issuecomment-6975699300
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke release checks. Reverting.

https://hydra.nixos.org/build/354229250/step/1/log

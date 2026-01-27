From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Fix modules meta.maintainers issues
Date: Tue, 27 Jan 2026 02:17:40 +0000
Message-ID: <484155.c3802707964@nixpkgs.nixlore.dev>
In-Reply-To: <484155@nixpkgs.nixlore.dev>
References: <484155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484155#issuecomment-3802707964
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My bad for using `maintainers` instead of `members` ^^', though I expected this to have been caught by any other CI

Exactly. The fact this is never checked in any form is quite surprising.

From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: the 64-bit client can't start games
Date: Thu, 16 Apr 2026 20:07:05 +0000
Message-ID: <505824.c4263060291@nixpkgs.nixlore.dev>
In-Reply-To: <505824@nixpkgs.nixlore.dev>
References: <505824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505824#issuecomment-4263060291
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't look fixed for me sadly. I'm able to switch to the rt3 client and restart it successfully, however subsequent launches of the client fail to load any game I try. I shared more information on the above issue report.

I tried adding libGL to extraLibraries which didn't seem to help.

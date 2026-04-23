From: "BlueDrink9" <BlueDrink9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Backport_to_Stable:_mesa_25.2.6_=E2=86=92_25.3.6?=
Date: Thu, 23 Apr 2026 01:11:01 +0000
Message-ID: <512226.c4301031807@nixpkgs.nixlore.dev>
In-Reply-To: <512226@nixpkgs.nixlore.dev>
References: <512226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512226#issuecomment-4301031807
X-GitHub-Login: BlueDrink9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't find a clear change log to find out where the fixes I need were introduced. I did find a help thread online where someone mentioned switching from 25.2.x to 23.5.x fixed an issue that sounds very similar to the one that I am having, crashing in a similar context and library. But it may have been a bug fix version on .3 rather than .2 that did it.

In the maintainers' experience, are Mesa Bugfix version increments usually unproblematic? It seems reasonable to me to get as many bug fixes into a stable release as possible, but of course I am biased because I have bugs that need fixing!

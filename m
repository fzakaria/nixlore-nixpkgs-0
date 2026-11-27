From: "Zorgosto" <Zorgosto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] tuxedo-drivers: 4.20.1 -> 4.25.0
Date: Fri, 27 Nov 2026 22:40:55 +0000
Message-ID: <583561.c7229529800@nixpkgs.nixlore.dev>
In-Reply-To: <583561@nixpkgs.nixlore.dev>
References: <583561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583561#issuecomment-7229529800
X-GitHub-Login: Zorgosto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe this should fix a build failure (#576266)? Is anything in particular holding this back from being merged?

It is merged in unstable, I don't see a reason why not, all Tuxedo users right now probably have their own little fix or they can't build the current kernel so yeah.

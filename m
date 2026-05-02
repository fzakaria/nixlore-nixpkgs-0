From: "xmnlz" <xmnlz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anytype: fix desktop entry wrapper
Date: Sat, 02 May 2026 18:40:30 +0000
Message-ID: <514596.c4364476780@nixpkgs.nixlore.dev>
In-Reply-To: <514596@nixpkgs.nixlore.dev>
References: <514596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514596#issuecomment-4364476780
X-GitHub-Login: xmnlz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that makes sense.

I’ve pushed another commit where I try to patch out the app creating its own .desktop file.
I’m not 100% sure if this is the right approach or if I missed something obvious.

Would be great if you could take another look.

cc: @autrimpo

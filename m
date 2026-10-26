From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL_mixer: 1.2.12-unstable-2026-10-10 -> 1.2.12-unstable-2026-10-17
Date: Mon, 26 Oct 2026 21:22:47 +0000
Message-ID: <578521.c6427642454@nixpkgs.nixlore.dev>
In-Reply-To: <578521@nixpkgs.nixlore.dev>
References: <578521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578521#issuecomment-6427642454
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> apparently, but i can't seem to find what umidi even is. We don't have any package providing `umidi.h`, and google only finds https://github.com/thefork/uMIDI (which is a hardware project, not a header-only library). Searching github, i find a midi library developed by Grame Research Laboratory 1996-2012, but that too isn't header-only. I am very confused what that dependency is even supposed to be. Searching some names of types on github comes back entirely empty. If you can tell me, that would be helpful...

Looks like https://github.com/mikrosk/umidi

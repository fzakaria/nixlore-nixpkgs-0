From: "roquess" <roquess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add TuringDB package
Date: Sun, 01 Feb 2026 19:33:50 +0000
Message-ID: <485413.c3831821791@nixpkgs.nixlore.dev>
In-Reply-To: <485413@nixpkgs.nixlore.dev>
References: <485413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485413#issuecomment-3831821791
X-GitHub-Login: roquess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Yeah, that failure is expected — I had some trouble merging the two commits earlier 😅
It’s now fixed, and the package builds correctly with the maintainer and meta = with lib; included.

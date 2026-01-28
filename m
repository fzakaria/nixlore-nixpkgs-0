From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: corretto11
Date: Wed, 28 Jan 2026 05:37:43 +0000
Message-ID: <484613.c3809100743@nixpkgs.nixlore.dev>
In-Reply-To: <484613@nixpkgs.nixlore.dev>
References: <484613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484613#issuecomment-3809100743
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @josh-sukheja, thanks for reporting this. I had seen this error when previously working on https://github.com/NixOS/nixpkgs/pull/472392 but confirmed that my changes in this PR did not cause the problem (i.e. master was already broken at that time). I will have a look into this, but definitely not this week.

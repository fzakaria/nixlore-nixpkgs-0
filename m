From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/services.dictd: init gcide at 0.54
Date: Fri, 25 Jul 2025 20:53:25 +0000
Message-ID: <427615.c3120320660@nixpkgs.nixlore.dev>
In-Reply-To: <427615@nixpkgs.nixlore.dev>
References: <427615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427615#issuecomment-3120320660
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I want to clarify before any misunderstanding that by squash, I mean eventually getting down to three commits: Adding yourself to maintainers list, extracting libmaa, dictdDBS.gcide: init

Ah, okay that seems reasonable, and I'll get on re-ordering changes and squashing thangs

---

Update 2025-07-25 08:24 UTC: I've re-ordered and squashed and updated commit messages :tada:

Currently I'm doing a `fsck` on the device hosting my NixOS install, had a hard-shutdown, so testing on my end if `libmaa` really is finally available via function arguments...  and that I didn't break `dictd`...  may be a _few_ hours away x-)

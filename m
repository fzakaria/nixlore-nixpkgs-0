From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: fix incorrect changelogs
Date: Mon, 27 Apr 2026 19:21:46 +0000
Message-ID: <514132.c4329802750@nixpkgs.nixlore.dev>
In-Reply-To: <514132@nixpkgs.nixlore.dev>
References: <514132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514132#issuecomment-4329802750
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that all `emacs*` targets listed here are false positives, since they already provide the aforementioned `meta` entries for both `homepage` and `changelog`.

Is it possible that there are more false positives?

From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-env: wrap python executable with --resolve-argv0
Date: Sun, 16 Nov 2025 02:42:21 +0000
Message-ID: <462090.r3469147641@nixpkgs.nixlore.dev>
In-Reply-To: <462090@nixpkgs.nixlore.dev>
References: <462090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462090#pullrequestreview-3469147641
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks a lot! I figured it was something in the wrapper, but didn’t dig into it yet.

Could you please add the justification for this to the commit message, so future contributors can see what happened here?

(Furthermore, wondering out loud: why is this only an issue on Darwin?!)

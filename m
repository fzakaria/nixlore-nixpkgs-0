From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS: Systemd unit-linking script rewrite for 60x speedups
Date: Mon, 19 Jan 2026 10:16:07 +0000
Message-ID: <479442.c3767533405@nixpkgs.nixlore.dev>
In-Reply-To: <479442@nixpkgs.nixlore.dev>
References: <479442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479442#issuecomment-3767533405
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m not sure how I should proceed now, I don’t think anybody really wants to review it, half the people want to RiiR but nobody except @ElvishJerricco has stepped up.

So I’m tempted to just merge the go impl for now.

Though who are the people that currently effectively maintain systemd? Maybe I should ping them on matrix.

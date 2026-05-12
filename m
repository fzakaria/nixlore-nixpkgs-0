From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pysma: 1.1.1 -> 1.1.3
Date: Tue, 12 May 2026 16:55:54 +0000
Message-ID: <494283.c4432851956@nixpkgs.nixlore.dev>
In-Reply-To: <494283@nixpkgs.nixlore.dev>
References: <494283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494283#issuecomment-4432851956
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ⏩ 1 package marked as broken and skipped:
> tests.home-assistant-component-tests.sma

So what did you test, if home-assistant was the sole consumer?

The test is now actually broken. It did work with 1.1.1 and does with 1.1.2.

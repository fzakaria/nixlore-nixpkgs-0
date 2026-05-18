From: "Swofty-Developments" <Swofty-Developments@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ryubing-canary: init at 1.3.309
Date: Mon, 18 May 2026 01:05:36 +0000
Message-ID: <520808.c4473300981@nixpkgs.nixlore.dev>
In-Reply-To: <520808@nixpkgs.nixlore.dev>
References: <520808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520808#issuecomment-4473300981
X-GitHub-Login: Swofty-Developments
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @06kellyjac @artemist @kek5chen, since you all maintain `ryubing` you felt like the most natural people to glance at this. It's a sibling `ryubing-canary` package tracking the canary release line, kept as a separate attribute so nothing about the stable package changes. The PR body has the full rationale and the one Avalonia font patch that canary needs on Linux.

If you have a few minutes to take a look I'd really appreciate it, no rush at all. Happy to adjust anything that feels off.

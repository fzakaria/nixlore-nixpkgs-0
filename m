From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkroot-utils: init at 0.5.3
Date: Mon, 13 Jul 2026 14:53:09 +0000
Message-ID: <536717.c4959287553@nixpkgs.nixlore.dev>
In-Reply-To: <536717@nixpkgs.nixlore.dev>
References: <536717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536717#issuecomment-4959287553
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They do seem a bit flaky. Got two failures before a success when rebuilding right now, rebuilding with `--check` afterwards hasn't failed again in a dozen attempts though.

I'll work with Rick to see if we can figure out the problem.

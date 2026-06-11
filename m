From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim-unwrapped: 0.12.2 -> 0.12.3
Date: Thu, 11 Jun 2026 16:42:24 +0000
Message-ID: <530655.c4682834032@nixpkgs.nixlore.dev>
In-Reply-To: <530655@nixpkgs.nixlore.dev>
References: <530655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530655#issuecomment-4682834032
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just built openscad thrice in a row since rebasing. I think it's fine now...

Also I really seem to need my extra list of tests to disable in order to get orgmode building...

Should we report the UI test problems to upstream? Kinda weird to me how they just accept the nondeterminisms in their test suite though...

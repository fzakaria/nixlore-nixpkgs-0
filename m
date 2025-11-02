From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI: Reviewers / request job failed, complaining about an unbound variable
Date: Sun, 02 Nov 2025 16:43:07 +0000
Message-ID: <457845.c3478095427@nixpkgs.nixlore.dev>
In-Reply-To: <457845@nixpkgs.nixlore.dev>
References: <457845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457845#issuecomment-3478095427
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that one is already fixed, but the next one was right behind. Should hopefully be fully fixed by https://github.com/NixOS/nixpkgs/pull/457838 and #457843 already, am just about to confirm.

You will have to rebase or close/open your PR to fix the job.

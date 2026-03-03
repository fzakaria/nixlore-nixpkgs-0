From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octave: 10.3.0 -> 11.1.0
Date: Tue, 03 Mar 2026 18:57:01 +0000
Message-ID: <495669.c3992959379@nixpkgs.nixlore.dev>
In-Reply-To: <495669@nixpkgs.nixlore.dev>
References: <495669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495669#issuecomment-3992959379
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think I found the issue with Claude, and fixed it with a conditional `hardeningDisable`.

I don't see this in the PR. Did that fix things? Or is the most recent `nixpkgs-review` comment the result after the `hardeningDisable` change?

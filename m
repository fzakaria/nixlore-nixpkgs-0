From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: diffoscope
Date: Tue, 23 Jun 2026 15:46:20 +0000
Message-ID: <527249.c4780925412@nixpkgs.nixlore.dev>
In-Reply-To: <527249@nixpkgs.nixlore.dev>
References: <527249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527249#issuecomment-4780925412
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relevant PRs from that diff:
- https://github.com/NixOS/nixpkgs/pull/530669
- https://github.com/NixOS/nixpkgs/pull/533700

Ping @aaronjheng @mdaniels5757

Edit: Reverting both PRs didn't fix it. I'm bisecting now.

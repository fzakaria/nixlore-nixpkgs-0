From: "robsliwi" <robsliwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ansible-core: 2.19.2 -> 2.19.3
Date: Fri, 10 Oct 2025 12:51:35 +0000
Message-ID: <450517.r3323243257@nixpkgs.nixlore.dev>
In-Reply-To: <450517@nixpkgs.nixlore.dev>
References: <450517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450517#pullrequestreview-3323243257
X-GitHub-Login: robsliwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Cannot reproduce the build failures of `ansible-runner` with the changes applied on top of current master (d8c903a0ad1). Hydra is happy, too.
`ansible-core` builds fine in 2.19.3 and works as intended.

Reviewed-by: robsliwi <robsliwi@users.noreply.github.com>

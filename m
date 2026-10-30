From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grpc: Split output derivation
Date: Fri, 30 Oct 2026 03:26:46 +0000
Message-ID: <577522.c6514216293@nixpkgs.nixlore.dev>
In-Reply-To: <577522@nixpkgs.nixlore.dev>
References: <577522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577522#issuecomment-6514216293
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, yeah passthru.tests was also the last thing I wanted to check, and I've built grpc.passthru.tests on x86_64-linux with no failures, so I think this is good to go.

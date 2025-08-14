From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: fix overflowing `fromHexString` tests and example
Date: Thu, 14 Aug 2025 16:57:45 +0000
Message-ID: <433710.r3121377451@nixpkgs.nixlore.dev>
In-Reply-To: <433710@nixpkgs.nixlore.dev>
References: <433710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433710#pullrequestreview-3121377451
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

oh yeah that is ..... a nasty thing to throw into a test in nixpkgs tbh. thanks for fixing it. lossful encoding is not ideal.

Reviewed-by: lf- <lf-@users.noreply.github.com>

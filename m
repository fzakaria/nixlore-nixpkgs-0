From: "remix7531" <remix7531@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.leanclient: 0.12.0 -> 0.13.0
Date: Thu, 10 Sep 2026 19:44:02 +0000
Message-ID: <544816.c5624464043@nixpkgs.nixlore.dev>
In-Reply-To: <544816@nixpkgs.nixlore.dev>
References: <544816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544816#issuecomment-5624464043
X-GitHub-Login: remix7531
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Superseding this with #561984: 0.13.2 is the current release and adds a runtime dependency this bump would not carry, watchfiles>=1.2.0, without which the build fails. Closing in favour of that.

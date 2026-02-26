From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.psycopg: skip failing test
Date: Thu, 26 Feb 2026 23:27:46 +0000
Message-ID: <494510.c3969841233@nixpkgs.nixlore.dev>
In-Reply-To: <494510@nixpkgs.nixlore.dev>
References: <494510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494510#issuecomment-3969841233
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> They worked fine when I merged the update. I'd like to understand why the fail now.

Yes, this is weird. Especially as everything was building fine ~4-5 hours ago.
It doesn't make sense.
Nonetheless, I can very reliably reproduce the build failure on `master`, on all four platforms.

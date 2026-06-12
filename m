From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [25.11] electron_{40,41,42}: updates
Date: Fri, 12 Jun 2026 14:21:58 +0000
Message-ID: <530963.c4692139229@nixpkgs.nixlore.dev>
In-Reply-To: <530963@nixpkgs.nixlore.dev>
References: <530963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530963#issuecomment-4692139229
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this a yarn-berry-fetcher or a yarn-berry version difference? The former would be a bug, and the latter would be very sad too.

`yarn-berry` version. 25.11 is on an older version (v4.11) while unstable and 26.05 have v4.14+ with a different lockfile version / format.

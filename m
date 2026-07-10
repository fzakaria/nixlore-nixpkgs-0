From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 8.15.0 -> 8.18.0
Date: Fri, 10 Jul 2026 14:53:34 +0000
Message-ID: <538739.r4672496038@nixpkgs.nixlore.dev>
In-Reply-To: <538739@nixpkgs.nixlore.dev>
References: <538739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538739#pullrequestreview-4672496038
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

If we target staging then we should drop the `dont-assert-unicode-17-emoji` patch since the issue has been resolved.

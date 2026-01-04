From: "davidkern" <davidkern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: 0.11.1 -> 0.12.2
Date: Sun, 04 Jan 2026 17:38:19 +0000
Message-ID: <428369.c3708279743@nixpkgs.nixlore.dev>
In-Reply-To: <428369@nixpkgs.nixlore.dev>
References: <428369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428369#issuecomment-3708279743
X-GitHub-Login: davidkern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MonaMayrhofer I ported the CPM handling from #476455 to this branch if you want to merge into your PR: https://github.com/davidkern/nixpkgs/commit/61a7d66a15bd388f903445995b82b108e40363b9

I checked it builds on linux-x86_64 and aarch64-darwin.

Or your PR could get merged and I could follow up with either this or the full refactor later.
Or I could make a new PR for the overall 0.11.1 -> 0.12.2 upgrade if you don't have time for it.

For me personally, I'll still be able to put time into tracy packaging, but will be slower after today because my holiday time is over.

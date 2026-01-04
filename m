From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freshrss: 1.27.1 -> 1.28.0
Date: Sun, 04 Jan 2026 20:34:21 +0000
Message-ID: <473921.c3708404244@nixpkgs.nixlore.dev>
In-Reply-To: <473921@nixpkgs.nixlore.dev>
References: <473921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473921#issuecomment-3708404244
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patches seems to be relatively contained:
https://github.com/FreshRSS/FreshRSS/commit/57e1a375cbd2db9741ff19167813344f8eff5772
https://github.com/FreshRSS/FreshRSS/commit/7d4854a0a4f5665db599f18c34035786465639f3

It might be possible to only backport them to avoid the BC.

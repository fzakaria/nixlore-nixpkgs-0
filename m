From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] botan3: 3.9.0 -> 3.10.0
Date: Fri, 07 Nov 2025 09:30:50 +0000
Message-ID: <459323.c3501493580@nixpkgs.nixlore.dev>
In-Reply-To: <459323@nixpkgs.nixlore.dev>
References: <459323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459323#issuecomment-3501493580
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> rehex not building seems unrelated to botan

I can confirm rehex is already broken on master.

We should apply this change to keepassxc as a patch (because waiting for a release would probably take too long) IMO.

Let's wait for a reaction first and push for a quick patch release.

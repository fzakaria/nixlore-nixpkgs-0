From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.3.3 -> 6.4.3
Date: Tue, 12 Aug 2025 11:33:59 +0000
Message-ID: <427944.c3178940382@nixpkgs.nixlore.dev>
In-Reply-To: <427944@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944#issuecomment-3178940382
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  > Subprocess killed

Probably out of memory during the build.

I'll see if I can spin up a binary cache for this branch so it's easier to test without a beefy build farm.

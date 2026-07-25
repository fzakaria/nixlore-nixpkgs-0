From: "Ambossmann" <Ambossmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] monotone, fetchmtn: drop
Date: Sat, 25 Jul 2026 14:04:58 +0000
Message-ID: <545610.c5078774629@nixpkgs.nixlore.dev>
In-Reply-To: <545610@nixpkgs.nixlore.dev>
References: <545610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545610#issuecomment-5078774629
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

21 years of upstream inactivity is not quite correct, the mirror we are building from just has it's default branch set weirdly. The last release was in 2014 and we are building from the tip of the [`net.venge.monotone.lapo.botan2`](https://github.com/7c6f434c/monotone-mirror/tree/net.venge.monotone.lapo.botan2) branch which was last updated 5 years ago.

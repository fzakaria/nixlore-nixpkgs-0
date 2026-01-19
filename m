From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-caller: drop
Date: Mon, 19 Jan 2026 14:17:02 +0000
Message-ID: <446076.c3768559438@nixpkgs.nixlore.dev>
In-Reply-To: <446076@nixpkgs.nixlore.dev>
References: <446076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446076#issuecomment-3768559438
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `proton-caller` does have a fork [here](https://github.com/gtors/proton-caller), with its last commit in 2023 (I assume that's because it doesn't have any bugs that need fixing). Not sure if this is enough of a reason to add it back to nixpkgs, but it would be great to have it back.

No activity in 3 years and only 11 stars doesn't look very promising, unfortunately. I'm afraid it is not popular enough to be added back to Nixpkgs as-is, and it is likely vulnerable to several classes of security issues due to its age.

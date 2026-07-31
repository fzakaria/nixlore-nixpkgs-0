From: "uwu-420" <uwu-420@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snouty: add work-around to hardcoded Debian cross toolchain name
Date: Fri, 31 Jul 2026 08:57:27 +0000
Message-ID: <540824.c5141143814@nixpkgs.nixlore.dev>
In-Reply-To: <540824@nixpkgs.nixlore.dev>
References: <540824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540824#issuecomment-5141143814
X-GitHub-Login: uwu-420
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amadaluzia Right, sorry. I meant the 26.05 backport #536367, which currently cherry-picks this fix. Since Snouty already fails on its base branch, this fix can be omitted.

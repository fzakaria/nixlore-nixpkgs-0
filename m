From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: fetch distros at build time
Date: Tue, 21 Apr 2026 15:10:51 +0000
Message-ID: <507728.r4148622069@nixpkgs.nixlore.dev>
In-Reply-To: <507728@nixpkgs.nixlore.dev>
References: <507728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507728#pullrequestreview-4148622069
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Why must Discord be such frustrating software...

Need to bypass the package itself to pin version, need to use OpenSSL, what nonsense will they throw next.

Great work with your analysis and thank you for figuring this out!

Code looks good, packages build (grumble at needing to compile OpenSSL) and run on our machine.

I will relish the day we can leave this Titan-forsaken platform.

Reviewed-by: Infinidoge <Infinidoge@users.noreply.github.com>

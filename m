From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] [26.05] croc: 10.4.3 -> 11.6.5
Date: Sun, 15 Nov 2026 19:03:09 +0000
Message-ID: <581426.c6899635148@nixpkgs.nixlore.dev>
In-Reply-To: <581426@nixpkgs.nixlore.dev>
References: <581426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581426#issuecomment-6899635148
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done: replaced with the 17 master commits for croc, cherry-picked one by one with -x (10.4.3 -> 11.6.5, identical to master)

Also, I took your `just update to the latest release` comment way to literarily 😂 At the time of writing there was a diff between our unstable and the latest upstream release, so that was thr reason I went for upstream.

I'd appreciate it if you can re-review @SuperSandro2000

From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.primp: mark as broken (requires outdated and unsecure version of boringssl)
Date: Mon, 20 Oct 2025 19:41:09 +0000
Message-ID: <448952.c3423478988@nixpkgs.nixlore.dev>
In-Reply-To: <448952@nixpkgs.nixlore.dev>
References: <448952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448952#issuecomment-3423478988
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm dropping primp in #453960 but was able to move the only direct dependent to httpx

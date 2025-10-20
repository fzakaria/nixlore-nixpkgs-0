From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.primp: mark as broken (requires outdated and unsecure version of boringssl)
Date: Mon, 20 Oct 2025 13:04:14 +0000
Message-ID: <448952.c3421982487@nixpkgs.nixlore.dev>
In-Reply-To: <448952@nixpkgs.nixlore.dev>
References: <448952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448952#issuecomment-3421982487
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to be fixed in #393230?

Edit: I see now that it's not, or rather, that it still overrides the package to use the outdated version

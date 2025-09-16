From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] {folly,fizz,mvfst,wangle,fbthrift,fb303,edencommon,watchman}: 2025.04.21.00 -> 2025.09.15.00
Date: Tue, 16 Sep 2025 01:25:55 +0000
Message-ID: <442473.c3294516564@nixpkgs.nixlore.dev>
In-Reply-To: <442473@nixpkgs.nixlore.dev>
References: <442473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442473#issuecomment-3294516564
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that’s just a flaky test; Python packages have tons of those. I can build `python3Packages.watchman` on top of the bump I just pushed, at least.

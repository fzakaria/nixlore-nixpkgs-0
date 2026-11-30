From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kronosnet: override .gitarchivever after fetch
Date: Mon, 30 Nov 2026 02:29:34 +0000
Message-ID: <595301.c7267053505@nixpkgs.nixlore.dev>
In-Reply-To: <595301@nixpkgs.nixlore.dev>
References: <595301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595301#issuecomment-7267053505
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To be clear: is nixpkgs policy going forward to use clean checkouts and always `autoreconfHook` then?

I don't know if the "policy" is written down anywhere, but I think most maintainers would agree that we should build from the unmodified source tree directly

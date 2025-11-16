From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-ares: fix IPv6 link-local DNS server support
Date: Sun, 16 Nov 2025 06:36:51 +0000
Message-ID: <462151.c3538085535@nixpkgs.nixlore.dev>
In-Reply-To: <462151@nixpkgs.nixlore.dev>
References: <462151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462151#issuecomment-3538085535
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that I can work around this on my Mac using my DNS server’s unadvertised IPv4 address, but fixing my servers to use that requires config changes I’d rather not make. Fortunately, I haven’t actually updated them yet, so they still work.

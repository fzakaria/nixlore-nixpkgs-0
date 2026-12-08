From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Firefox: 161.0.1 -> 162.0; nss_latest: 3.133 -> 3.134
Date: Tue, 08 Dec 2026 23:57:49 +0000
Message-ID: <599384.c7535227753@nixpkgs.nixlore.dev>
In-Reply-To: <599384@nixpkgs.nixlore.dev>
References: <599384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599384#issuecomment-7535227753
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to figure out where to copy the header files from, and then we can update latest to 3.135, barring any further API breakage. I'm here to test Firefox Rapid, if you need that, but for now I need to ship 162 to the stable releases.

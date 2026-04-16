From: "boustanihani" <boustanihani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sniffnet Bug: libpcap error: Attempt to create packet socket failed - CAP_NET_RAW may be required
Date: Thu, 16 Apr 2026 15:31:41 +0000
Message-ID: <510631.c4261312194@nixpkgs.nixlore.dev>
In-Reply-To: <510631@nixpkgs.nixlore.dev>
References: <510631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510631#issuecomment-4261312194
X-GitHub-Login: boustanihani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current workaround: starting with `sudo -E sniffnet` solves the problem.

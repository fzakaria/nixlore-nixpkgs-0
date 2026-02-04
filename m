From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rollo-printer: init at 1.8.4
Date: Wed, 04 Feb 2026 18:22:16 +0000
Message-ID: <464258.c3849023407@nixpkgs.nixlore.dev>
In-Reply-To: <464258@nixpkgs.nixlore.dev>
References: <464258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464258#issuecomment-3849023407
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @shymega , I was about to add a review, then I discovered that the [`homepage`](https://www.rollo.com/driver-linux/) also provides a "Souce tarball".  I think nixpkgs tries to build from source whenever possible.  Is it possible to compile the driver from that source tarball?  That would also increase the probability that it can be used on other architectures.

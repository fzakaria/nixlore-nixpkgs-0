From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-containers: allow hard-coding container veth MAC address & add IPv6 SLAAC test case
Date: Mon, 04 May 2026 13:38:29 +0000
Message-ID: <462775.c4371506629@nixpkgs.nixlore.dev>
In-Reply-To: <462775@nixpkgs.nixlore.dev>
References: <462775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462775#issuecomment-4371506629
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@m1cr0man Awesome, thanks for landing this! Of course, the instant it got merged, I noticed a typo while looking at the diff. I don't think it actually breaks anything in practice, but nonetheless here's a fix: #516513.

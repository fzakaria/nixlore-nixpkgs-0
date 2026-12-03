From: "AlexandreTunstall" <AlexandreTunstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] haskell.compiler.microhs: 0.15.4.0 -> 0.16.8.0
Date: Thu, 03 Dec 2026 08:34:04 +0000
Message-ID: <596914.c7372443560@nixpkgs.nixlore.dev>
In-Reply-To: <596914@nixpkgs.nixlore.dev>
References: <596914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596914#issuecomment-7372443560
X-GitHub-Login: AlexandreTunstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't extensively tested the new version of the compiler, so I can't comment much on whether it has regressed or not. The few Haskell packages that @sternenseemann and I have previously identified as working continue to work after the change AFAIK.

From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] calibre: 8.16.2 -> 9.4.0; python3.13 -> python3.14; fix build
Date: Wed, 04 Mar 2026 15:01:44 +0000
Message-ID: <494483.c3998108477@nixpkgs.nixlore.dev>
In-Reply-To: <494483@nixpkgs.nixlore.dev>
References: <494483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494483#issuecomment-3998108477
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I think the idea is to backport the individual security patches:

https://github.com/NixOS/nixpkgs/issues/494339
https://github.com/NixOS/nixpkgs/issues/494340
https://github.com/NixOS/nixpkgs/issues/495148

And now:

#496127

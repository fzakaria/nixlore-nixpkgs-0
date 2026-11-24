From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nnd: use the default rustPlatform, fix static build
Date: Tue, 24 Nov 2026 17:30:46 +0000
Message-ID: <589914.c7139305326@nixpkgs.nixlore.dev>
In-Reply-To: <589914@nixpkgs.nixlore.dev>
References: <589914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589914#issuecomment-7139305326
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! That clears up things. I applied your diff and tested the build, glibc and static works as expected!

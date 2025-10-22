From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: PURL fetcher introduction
Date: Wed, 22 Oct 2025 13:10:52 +0000
Message-ID: <454333.c3432298621@nixpkgs.nixlore.dev>
In-Reply-To: <454333@nixpkgs.nixlore.dev>
References: <454333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454333#issuecomment-3432298621
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still a bit uneasy about doing this without a plan for handling Cargo/NPM/etc libraries.  I'd like to hear from other people who do think this is good to go (e.g. @arianvp) what they imagine the path to having complete pURL information to look like.

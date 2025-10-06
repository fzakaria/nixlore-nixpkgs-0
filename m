From: "tsandrini" <tsandrini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yosys: 0.55 -> 0.57
Date: Mon, 06 Oct 2025 16:49:17 +0000
Message-ID: <442072.c3372795575@nixpkgs.nixlore.dev>
In-Reply-To: <442072@nixpkgs.nixlore.dev>
References: <442072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442072#issuecomment-3372795575
X-GitHub-Login: tsandrini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that the package builds and works on `x86_64-linux` as expected, but it seems like this bump generates a bunch of regressions in packages dependent on yosys :/

From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] treewide: move CXXFLAGS into env for structuredAttrs
Date: Sat, 21 Feb 2026 10:00:31 +0000
Message-ID: <490778.c3938540612@nixpkgs.nixlore.dev>
In-Reply-To: <490778@nixpkgs.nixlore.dev>
References: <490778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490778#issuecomment-3938540612
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you be more specific? It builds fine for me (on `x86_64-linux`), with and without `__structuredAttrs` enabled, as well as on Hydra (on `x86_64-linux` and `aarch64-linux`), and `nixosTests.freeswitch` passes as well.

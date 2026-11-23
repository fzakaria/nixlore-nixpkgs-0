From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capstone: modernize
Date: Mon, 23 Nov 2026 21:17:27 +0000
Message-ID: <565405.r6029666371@nixpkgs.nixlore.dev>
In-Reply-To: <565405@nixpkgs.nixlore.dev>
References: <565405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565405#pullrequestreview-6029666371
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can confirm no change in CA hash of the output (on `x86_64-linux` and on top of master), but it would be nice if you could add `pkgConfigModules`/`testMetaPkgConfig` as well.

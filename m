From: "stealthybox" <stealthybox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [25.11] fluxcd: 2.7.5 -> 2.8.6
Date: Tue, 05 May 2026 07:12:04 +0000
Message-ID: <515651.c4377204634@nixpkgs.nixlore.dev>
In-Reply-To: <515651@nixpkgs.nixlore.dev>
References: <515651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515651#issuecomment-4377204634
X-GitHub-Login: stealthybox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok those are pushed

hmm, will `buildGo126Module` cause the auto backports to fail?

it would be possible to make the ryantm update script match the go version from upstream as well -- then there would be no conflict with the release branch

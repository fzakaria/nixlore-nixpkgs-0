From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/network-interfaces: allow setting virtualOwner to null
Date: Wed, 14 Jan 2026 08:43:41 +0000
Message-ID: <479944.c3748442923@nixpkgs.nixlore.dev>
In-Reply-To: <479944@nixpkgs.nixlore.dev>
References: <479944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479944#issuecomment-3748442923
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, `nixosTests.tayga` already tests that tun's fd can be accessed by a non-privileged user.

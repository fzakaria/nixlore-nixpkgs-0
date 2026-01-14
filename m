From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/network-interfaces: allow setting virtualOwner to null
Date: Wed, 14 Jan 2026 07:11:44 +0000
Message-ID: <479944.c3748124233@nixpkgs.nixlore.dev>
In-Reply-To: <479944@nixpkgs.nixlore.dev>
References: <479944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479944#issuecomment-3748124233
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can add a use of `virtualOwner` in `nixosTests.networking.*.virtual`? I'd like to ensure both backends behave the same way.

From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeromq: Fix cross-compilation
Date: Sun, 27 Jul 2025 02:18:59 +0000
Message-ID: <428281.c3123780018@nixpkgs.nixlore.dev>
In-Reply-To: <428281@nixpkgs.nixlore.dev>
References: <428281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428281#issuecomment-3123780018
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like azmq failed a test on staging https://logs.ofborg.org/?key=nixos/nixpkgs.428281&attempt_id=f0069776-341e-45e7-812e-999ed7eed8b0, which builds fine on master now. Should not be related to this, though

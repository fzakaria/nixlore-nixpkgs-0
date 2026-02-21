From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katawa-shoujo-re-engineered: compile rpy files in the build phase
Date: Sat, 21 Feb 2026 02:39:21 +0000
Message-ID: <490290.c3937981853@nixpkgs.nixlore.dev>
In-Reply-To: <490290@nixpkgs.nixlore.dev>
References: <490290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490290#issuecomment-3937981853
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh so renpy depends on python-ecdsa which is a purely educational crypto library that is absolutely not meant for usage anywhere
can't even play games without PermittedInsecurePackages

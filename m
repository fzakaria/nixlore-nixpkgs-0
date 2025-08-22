From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest: don't wrap binaries
Date: Fri, 22 Aug 2025 15:33:13 +0000
Message-ID: <435749.c3214791752@nixpkgs.nixlore.dev>
In-Reply-To: <435749@nixpkgs.nixlore.dev>
References: <435749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435749#issuecomment-3214791752
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems okay to me, but I don't have the mental model to guess whether this could break anything. Also not sure about out of tree use.

I did run a build of lix out of lack of inspiration and it got as far as bmake being unrelatedly broken after having successfully built a whole lot of python so it's *probably* not blatantly busted at least.

From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docuseal: remove in-tree yarn.lock
Date: Mon, 10 Nov 2025 20:23:24 +0000
Message-ID: <459892.c3513759930@nixpkgs.nixlore.dev>
In-Reply-To: <459892@nixpkgs.nixlore.dev>
References: <459892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459892#issuecomment-3513759930
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i guess it was some kind of network-timeout on my end... sorry but now it builds.

> What was being solved with the patch in the first place?

the yarn part used to be unable to handle direct git-deps. but I guess with the new one it is resolved.

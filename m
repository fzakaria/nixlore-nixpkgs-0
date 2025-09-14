From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI labelling and branch for PRs that rebuild all NixOS tests
Date: Sun, 14 Sep 2025 06:54:59 +0000
Message-ID: <437208.c3289280153@nixpkgs.nixlore.dev>
In-Reply-To: <437208@nixpkgs.nixlore.dev>
References: <437208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437208#issuecomment-3289280153
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maximilian Bosch ***@***.***> writes:

> That being said, having a branch is one thing, but a few details (i.e. merge the bump into the branch, then merge the branch) and whether/not to have this for stable were some details I wanted to also get some feedback on.

The merging strategy sounds right to me.  I think we should start with unstable and then evaluate whether we need it for stable.

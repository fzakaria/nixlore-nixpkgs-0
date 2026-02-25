From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.pyhumps
Date: Wed, 25 Feb 2026 21:32:36 +0000
Message-ID: <494075.c3962224999@nixpkgs.nixlore.dev>
In-Reply-To: <494075@nixpkgs.nixlore.dev>
References: <494075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494075#issuecomment-3962224999
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems the [update to 3.9.0](https://github.com/NixOS/nixpkgs/pull/482364) broke it specifically [this](https://github.com/nficano/humps/pull/295) upstream PR.

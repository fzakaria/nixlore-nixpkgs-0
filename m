From: "rjpcasalino" <rjpcasalino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: awscli2
Date: Sat, 11 Oct 2025 06:32:44 +0000
Message-ID: <449266.c3392980601@nixpkgs.nixlore.dev>
In-Reply-To: <449266@nixpkgs.nixlore.dev>
References: <449266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449266#issuecomment-3392980601
X-GitHub-Login: rjpcasalino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Locally I worked round this by adding "tests/unit/customizations" to disabledTestPaths, but I didn't investigate to see if there's a better fix. I've only used a small subset of the functionality, but haven't run into any issues yet.

Stuff like this is why n00bs will never embrace Nix or NixOS and it's a [raw deal](https://en.wikipedia.org/wiki/Raw_Deal_(1986_film)) because it'd be nice if there were a way to express a fix like this to a build failure akin to one like this

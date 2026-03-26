From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.devpi-web: 5.0.1 -> 5.0.2
Date: Thu, 26 Mar 2026 17:39:27 +0000
Message-ID: <501458.c4136901189@nixpkgs.nixlore.dev>
In-Reply-To: <501458@nixpkgs.nixlore.dev>
References: <501458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501458#issuecomment-4136901189
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> According to the dev it's the sandbox, but I can't be sure, I don't have a way to test it myself. It's also a test that was just now added in this release that tests a feature that is not critical for operation as far as I understand it.

Then just drop that part of changes? As hydra would be able to build it without the change.

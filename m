From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Mon, 11 May 2026 18:10:40 +0000
Message-ID: <514876.c4423480749@nixpkgs.nixlore.dev>
In-Reply-To: <514876@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#issuecomment-4423480749
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Awesome. Here are the last few changes I would make, then I'm happy to approve (after squashing).
> 
> I think that last commit should include everything. I also changed the commit messages for `frobby`, `mathic`, and `mathicgb` to reflect the correct versions.

There was a typo in the `Macaulay2` `package.nix` file (`configurePlatgforms` -> `configurePlatforms`).

From: "alfarelcynthesis" <alfarelcynthesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pysdl3: allow update script to update docfiles
Date: Mon, 18 May 2026 22:10:29 +0000
Message-ID: <516273.c4482686318@nixpkgs.nixlore.dev>
In-Reply-To: <516273@nixpkgs.nixlore.dev>
References: <516273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516273#issuecomment-4482686318
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added `docfiles` to `passthru` so each has a canonical attrpath to be updated through.

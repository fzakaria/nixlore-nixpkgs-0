From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.pyhumps
Date: Fri, 27 Feb 2026 08:27:37 +0000
Message-ID: <494075.c3971519456@nixpkgs.nixlore.dev>
In-Reply-To: <494075@nixpkgs.nixlore.dev>
References: <494075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494075#issuecomment-3971519456
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have opened https://github.com/nficano/humps/pull/305 that should fix this. We could wait a few days see if there is any movement or pull the patch into nixpkgs immediately since I don't have high hopes that anything will happen. The project seems to be on lifeline, with the newest release never making it onto pypi and nobody noticing that the tests have been failing for almost 3 years.

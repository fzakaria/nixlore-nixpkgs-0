From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git.hq.sig7.se blocks connections due to overly strict rate limits
Date: Fri, 21 Nov 2025 20:24:39 +0000
Message-ID: <463147.c3564482257@nixpkgs.nixlore.dev>
In-Reply-To: <463147@nixpkgs.nixlore.dev>
References: <463147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463147#issuecomment-3564482257
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I say they don't want that people can use their software freely.

They only don't want to bear the cost and effort of dealing with incomprehensible automation, and as nobody knows why a hundred of redownloads per hour comes from GHA, I agree that marking this incomprehensible is understandable. 

> Normally we don't accept third party mirrors as it is just not reliable source long term. 

Git mirrorson GitHub updated by the package maintainer are basically as reliable as having any package maintenance. I guess GitHub can unperson the maintainer and that's probably the only case where there is a practical reliability differential (as we lose not only updates but any access).

> But a big chunk has that and we should be working in a direction that more and more packages have that.

We are nowhere close to coverage there opposing justified exceptions makes any sense at all whatsoever.

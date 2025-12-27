From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clarification request: use of project maturity/popularity as package rejection criteria
Date: Sat, 27 Dec 2025 23:14:47 +0000
Message-ID: <474647.c3694287532@nixpkgs.nixlore.dev>
In-Reply-To: <474647@nixpkgs.nixlore.dev>
References: <474647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474647#issuecomment-3694287532
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are my considerations:

Nixpkgs already contains thousands of automatically generated package definitions and completely obscure software, so the project maturity/populatity argument for rejecting a package addition is pretty weak. It is something to take into consideration, but not a hard requirement. IMHO, if someone is willing to maintain a package it means it useful enough to be included.
 
However, in this instance, the would be Nixpkgs maintainer (you) is also the upstream maintainer, so there is a conflict of interest and my last consideration doesn't apply. In this case it should be another Nixpkgs maintainer to judge, and in fact at least one is opposing and I don't see anyone else appealing to their decision. So, that settles the question for me.

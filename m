From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: require GitHub handle (documentation)
Date: Wed, 27 Aug 2025 16:05:48 +0000
Message-ID: <437469.c3228824983@nixpkgs.nixlore.dev>
In-Reply-To: <437469@nixpkgs.nixlore.dev>
References: <437469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437469#issuecomment-3228824983
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's still correct, even after this and #437085; you don't need to be a maintainer to contribute. Although, I wonder if it should now have a caveat, for clarity?

I see what you mean. I think it would not actually help clarity if we mentioned the fact that you need a github account to be a maintainer. That's because at this stage, for the very first contribution, you don't even know what a maintainer is. If you're really in the situation that you don't want / have a github account, reading up on the maintainer thing might lead you to believe that you couldn't propose the addition of a new package. But that's not true, you could do that, somebody else would just have to commit to maintaining it (and opening the actual PR). Thus.. I'd say it's probably more confusing than helpful to mention it there, at least that's how I feel.

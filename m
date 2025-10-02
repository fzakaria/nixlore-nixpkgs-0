From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: rename romner-set to azey7f
Date: Thu, 02 Oct 2025 07:13:02 +0000
Message-ID: <444507.c3359518208@nixpkgs.nixlore.dev>
In-Reply-To: <444507@nixpkgs.nixlore.dev>
References: <444507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444507#issuecomment-3359518208
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current maintainer pings are limited:
- #446546 doesn't cause rebuilds. Without rebuilds, no ping.
- #347797 doesn't cause a rebuild of the *package* either, adding a passthru doesn't change the package. no ping for that.

Edit: To clarify - for the second PR, if there was no ping, that also means you are not recognized as the package maintainer of that package either.

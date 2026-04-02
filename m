From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: add aliases for packages that have been renamed on unstable
Date: Thu, 02 Apr 2026 20:14:31 +0000
Message-ID: <494418.r4052968132@nixpkgs.nixlore.dev>
In-Reply-To: <494418@nixpkgs.nixlore.dev>
References: <494418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494418#pullrequestreview-4052968132
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I did *not* check all the aliases, but I agree that this is a good thing to do.

I'd go as far as: This is not only a hotfix, but a good general approach to this kind of change. It allows us to move fast on unstable, while keeping compatibility. Everything that slows us down on unstable without good reason is just additional maintenance effort pushed to the future and should be avoided.

Reviewed-by: wolfgangwalther <wolfgangwalther@users.noreply.github.com>

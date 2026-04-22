From: "ern775" <ern775@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solidtime-desktop: fix build
Date: Wed, 22 Apr 2026 18:52:05 +0000
Message-ID: <512338.c4299110570@nixpkgs.nixlore.dev>
In-Reply-To: <512338@nixpkgs.nixlore.dev>
References: <512338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512338#issuecomment-4299110570
X-GitHub-Login: ern775
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I honestly have no clue why you might be getting that error but it looks like it could be an upstream issue to me. It might be a good idea to test the release deb/rpm packages (or build from source normally) and make an issue about it upstream.

Other than that, if you believe that this is okay as it is right now, it should be good to merge after hensoko reviews this as well.

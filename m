From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: respect separateDebugInfo setting
Date: Sun, 07 Sep 2025 20:02:33 +0000
Message-ID: <433122.c3264007872@nixpkgs.nixlore.dev>
In-Reply-To: <433122@nixpkgs.nixlore.dev>
References: <433122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433122#issuecomment-3264007872
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing, I guess? The `vim-unwrapped` failure is concerning. I'll try to rebase shortly on the latest and force-push.

I'm not sure everyone came to agreement on whether Nix should change the release type for build systems which have a notion of release type. I personally am in favor. @emilazy @alyssais any thoughts?

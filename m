From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome-plots: init at 0.8.5
Date: Thu, 07 May 2026 10:00:37 +0000
Message-ID: <504949.c4396126250@nixpkgs.nixlore.dev>
In-Reply-To: <504949@nixpkgs.nixlore.dev>
References: <504949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504949#issuecomment-4396126250
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rpmcruz are you still interested in upstreaming this package to nixpkgs? Did you find out which of the proposed changes led to the package not being able to build?

Normally, it should not matter on which OS you are on when building a package from within the git repository. If the repo is checked out to the master branch, it will be built against that, regardless of your own OS or OS version.

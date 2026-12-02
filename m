From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] avahi: add some additional build flags, and a little housecleaning
Date: Wed, 02 Dec 2026 10:16:33 +0000
Message-ID: <568093.c7342225930@nixpkgs.nixlore.dev>
In-Reply-To: <568093@nixpkgs.nixlore.dev>
References: <568093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568093#issuecomment-7342225930
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Pandapip1, adding `strictDeps` seems to have broken the build of `python3Packages.avahi`. Could you take a look at https://github.com/NixOS/nixpkgs/pull/596538?

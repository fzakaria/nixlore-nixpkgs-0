From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beamPackages.buildMix: compile non-deterministic deps in $out/src
Date: Fri, 01 May 2026 13:03:59 +0000
Message-ID: <506184.c4359393043@nixpkgs.nixlore.dev>
In-Reply-To: <506184@nixpkgs.nixlore.dev>
References: <506184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506184#issuecomment-4359393043
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why is it necessary to change the global default for this? Can't surface, or other packages, disable deterministic individually?

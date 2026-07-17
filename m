From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beamPackages.buildMix: compile non-deterministic deps in $out/src
Date: Fri, 17 Jul 2026 12:18:34 +0000
Message-ID: <506184.c5003187480@nixpkgs.nixlore.dev>
In-Reply-To: <506184@nixpkgs.nixlore.dev>
References: <506184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506184#issuecomment-5003187480
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

surface writes to config?!? could they, not? that seems like a bad practice that we're enabling instead of pushing back on.

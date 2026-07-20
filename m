From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vector: skip flakey test
Date: Mon, 20 Jul 2026 12:40:42 +0000
Message-ID: <542047.c5022329889@nixpkgs.nixlore.dev>
In-Reply-To: <542047@nixpkgs.nixlore.dev>
References: <542047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542047#issuecomment-5022329889
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah this is a big build, that's probably pushing the limits of your system. I've actually started monitoring it a bit more closely because if it gets much bigger we may have issues in hydra on the default sizing. Out of curiosity how long does it take you to build this? :)

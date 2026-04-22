From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: forgejo
Date: Wed, 22 Apr 2026 03:07:47 +0000
Message-ID: <512239.c4293259595@nixpkgs.nixlore.dev>
In-Reply-To: <512239@nixpkgs.nixlore.dev>
References: <512239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512239#issuecomment-4293259595
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've re-queued the hydra build (and kicked off a local one to verify). The patch had to be removed because it's in v15, but maybe they didn't fix all the flakiness?

From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beam29Packages.erlang: 29.0-rc3 -> 29.0
Date: Wed, 13 May 2026 15:56:08 +0000
Message-ID: <519787.c4442848732@nixpkgs.nixlore.dev>
In-Reply-To: <519787@nixpkgs.nixlore.dev>
References: <519787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519787#issuecomment-4442848732
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rebar3 seems to be broken https://github.com/erlang/rebar3/pull/2996

This was likely already broken on the rc's, so I think we should move forward without rebar3 working.

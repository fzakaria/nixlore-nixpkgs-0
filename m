From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] erlang_26, elixir_1_15, elixir_1_16: remove as EOL
Date: Tue, 07 Apr 2026 16:37:44 +0000
Message-ID: <505827.c4200678549@nixpkgs.nixlore.dev>
In-Reply-To: <505827@nixpkgs.nixlore.dev>
References: <505827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505827#issuecomment-4200678549
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The pleroma build failure appears to be caused by `mochiweb`, which is pinned to version 2.18.0, released in 2018:

Yeah, it's pretty out of date, but strangely this is building in pleroma's CI.

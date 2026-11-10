From: "spotdemo4" <spotdemo4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: add coreutils to launcher runtimePath
Date: Tue, 10 Nov 2026 21:40:19 +0000
Message-ID: <586330.c6779979431@nixpkgs.nixlore.dev>
In-Reply-To: <586330@nixpkgs.nixlore.dev>
References: <586330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586330#issuecomment-6779979431
X-GitHub-Login: spotdemo4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adamcstephens I can't reproduce the `beamMinimal29Packages.rebar3` failure, it's probably just flaky. I don't have an `aarch64-darwin` machine to test `mercury` but I assume it's just flaky too, can you re-run?

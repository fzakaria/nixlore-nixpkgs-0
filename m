From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo-runner: unbreak on darwin
Date: Mon, 08 Dec 2025 17:47:42 +0000
Message-ID: <468841.c3628264944@nixpkgs.nixlore.dev>
In-Reply-To: <468841@nixpkgs.nixlore.dev>
References: <468841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468841#issuecomment-3628264944
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed on matrix, maybe we only ubreak the runner for now? It's the most immediately useful, less complicated, and if someone really wants the server on darwin they should step up to maintain it on that platofmr.

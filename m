From: "chordtoll" <chordtoll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.pyml: fix hash mismatch error
Date: Mon, 05 Jan 2026 01:06:14 +0000
Message-ID: <475491.c3708624353@nixpkgs.nixlore.dev>
In-Reply-To: <475491@nixpkgs.nixlore.dev>
References: <475491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475491#issuecomment-3708624353
X-GitHub-Login: chordtoll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Misread the above comment, editing my answer: confirmed stdcompat is still broken on at least ocaml 5.3.0, I'm looking into if it's possible to fix that by picking a different version.

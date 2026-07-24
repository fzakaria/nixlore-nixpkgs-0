From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Merge coq-modules and rocq-modules derivations
Date: Fri, 24 Jul 2026 12:32:10 +0000
Message-ID: <541797.c5069874827@nixpkgs.nixlore.dev>
In-Reply-To: <541797@nixpkgs.nixlore.dev>
References: <541797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541797#issuecomment-5069874827
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests in the Coq Nix Toolbox PR seem to pass, so I'm going to rebase this PR/fix the conflicts, clean up the commit history, and finalize the last few bits (update the doc and move the remaining derivations from `coq-modules/` to `rocq-modules/` to be able to delete this folder entirely)

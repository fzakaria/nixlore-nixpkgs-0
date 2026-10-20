From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xtb: fix updateScript with version-regex
Date: Tue, 20 Oct 2026 10:03:09 +0000
Message-ID: <576226.c6288437411@nixpkgs.nixlore.dev>
In-Reply-To: <576226@nixpkgs.nixlore.dev>
References: <576226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576226#issuecomment-6288437411
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks! Build is failing though.

Oops, I'm sorry, looks like I forgot to run nixpkgs-review-gha on this PR, I'm on a nix-darwin machine so I was using that to check builds after adding regexes.

In that case, let's just include the regex to this one. :) Done, thank you!

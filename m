From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] treewide: prepare Rust packages for structuredAttrs by putting variables in env
Date: Thu, 08 Jan 2026 09:07:52 +0000
Message-ID: <472376.c3722908785@nixpkgs.nixlore.dev>
In-Reply-To: <472376@nixpkgs.nixlore.dev>
References: <472376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472376#issuecomment-3722908785
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems like CI didn't run to completion on this one (?), at least there is a red X on the last commit somehow.

Actually that red X was from a re-run triggered by @vcunat after the PR was already merged. Looking at the original run, everything passed.

The labels were 3 weeks old. I suspect that this only turned into a mass-rebuild within the last few weeks? That's the most likely explanation.

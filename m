From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/captive-browser: attrs -> toml
Date: Sun, 19 Jul 2026 18:00:34 +0000
Message-ID: <538992.c5016799522@nixpkgs.nixlore.dev>
In-Reply-To: <538992@nixpkgs.nixlore.dev>
References: <538992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538992#issuecomment-5016799522
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a bunch of changes to the module sitting locally. The only thing that was worth saving was the "use a proper generator instead of inlining a semi-structured format" that this PR covers. I agree that the net effect is not much, but it *is* cleaner.

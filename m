From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixosTests/cosmic: move core logic into a dedicated script
Date: Wed, 10 Jun 2026 03:50:29 +0000
Message-ID: <519448.c4666279340@nixpkgs.nixlore.dev>
In-Reply-To: <519448@nixpkgs.nixlore.dev>
References: <519448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519448#issuecomment-4666279340
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not yet have the time to figure out why `ydotool` can be called from `$PATH` but `ydotoold` can be. I'll work on it in a consecutive PR. For now, I've addressed all concerns except for the ydotool one.

Jeremy mentioned we'll get new tags in ~12 hours of writing this. As such, I'd prefer to merge this before that.

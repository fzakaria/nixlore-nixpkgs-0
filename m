From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] various: refactor, mainly switch to finalAttrs pattern
Date: Sat, 07 Feb 2026 04:37:24 +0000
Message-ID: <487760.r3766234587@nixpkgs.nixlore.dev>
In-Reply-To: <487760@nixpkgs.nixlore.dev>
References: <487760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487760#pullrequestreview-3766234587
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Went through every file, diff looks good to me.

The main thing is the commit titles; drop the `a bit` part, as that's really relative and most past refactors are just titled `packagename: refactor`.

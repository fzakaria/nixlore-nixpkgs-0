From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libqmi: enable strictDeps
Date: Mon, 27 Apr 2026 09:42:18 +0000
Message-ID: <509396.c4325870761@nixpkgs.nixlore.dev>
In-Reply-To: <509396@nixpkgs.nixlore.dev>
References: <509396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509396#issuecomment-4325870761
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Should we use `bashNonInteractive` instead for fixing up the shebang? That's what I've used in similar PRs (didn't diff this one yet because I was looking for the feedback first).

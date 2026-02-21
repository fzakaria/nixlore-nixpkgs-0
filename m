From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xz: add meta.mainProgram
Date: Sat, 21 Feb 2026 18:03:25 +0000
Message-ID: <492676.c3939178965@nixpkgs.nixlore.dev>
In-Reply-To: <492676@nixpkgs.nixlore.dev>
References: <492676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492676#issuecomment-3939178965
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not change the base branch to e.g. staging instead of closing?

Valid question and I was considering it, but then again a mass rebuild just for this is probably not worth it. It's probably best to bundle it with another change to xz (like version bump or something else).

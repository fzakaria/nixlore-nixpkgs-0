From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omp: 19.4.2 -> 19.4.4
Date: Fri, 04 Dec 2026 21:47:25 +0000
Message-ID: <597646.c7425142542@nixpkgs.nixlore.dev>
In-Reply-To: <597646@nixpkgs.nixlore.dev>
References: <597646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597646#issuecomment-7425142542
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this wouldn't be a straight backport though. It'd be grouping multiple together, which the backport action can't handle.

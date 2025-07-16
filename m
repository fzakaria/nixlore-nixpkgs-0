From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] haskellPackages.Agda: set `mainProgram`
Date: Wed, 16 Jul 2025 17:38:22 +0000
Message-ID: <425851.c3079597734@nixpkgs.nixlore.dev>
In-Reply-To: <425851@nixpkgs.nixlore.dev>
References: <425851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425851#issuecomment-3079597734
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this is the one that's able to be bypassed. It's pointing out the changes you did manually.

> Occasionally, it is not possible to cherry-pick exactly the same patch. This most frequently happens when resolving merge conflicts while cherry-picking or when updating minor versions of packages which have already advanced to the next major on unstable. If you need to merge this PR despite the warnings, please dismiss this review.

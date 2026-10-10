From: "aliheidary1381" <aliheidary1381@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] logseq_2: init at 2.0.2
Date: Sat, 10 Oct 2026 19:33:28 +0000
Message-ID: <516682.c6101381858@nixpkgs.nixlore.dev>
In-Reply-To: <516682@nixpkgs.nixlore.dev>
References: <516682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516682#issuecomment-6101381858
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built and tested on x86_64-linux with `nixpkgs-review`.
(With the suggested changes,) both `logseq_2` (DB) and `logseq-og` (Markdown) build cleanly and run without binary or desktop item collisions.
You could split this PR if you wanted to speed up the review process. One adding logseq_2, and one fixing the og.

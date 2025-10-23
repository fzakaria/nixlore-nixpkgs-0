From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prettier: don't put anything in package root, and wrap plugins properly
Date: Thu, 23 Oct 2025 20:01:13 +0000
Message-ID: <454726.r3372361587@nixpkgs.nixlore.dev>
In-Reply-To: <454726@nixpkgs.nixlore.dev>
References: <454726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454726#pullrequestreview-3372361587
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for the fix, I tested it and looks good!

Nit: since the plugins fix is separate from fixing the output directory structure, can you put it in a different commit?

Also the PR description is messed up, maybe you forgot a closing ```?

Reviewed-by: gepbird <gepbird@users.noreply.github.com>

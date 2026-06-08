From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gleam: fix linux build by skipping network test
Date: Mon, 08 Jun 2026 15:21:42 +0000
Message-ID: <529551.c4650509846@nixpkgs.nixlore.dev>
In-Reply-To: <529551@nixpkgs.nixlore.dev>
References: <529551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529551#issuecomment-4650509846
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tweaked the comment, but I didn't add anything about darwin. It seems self explanatory to me that we don't want network requests in tests in nixpkgs.

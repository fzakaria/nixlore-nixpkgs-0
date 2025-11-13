From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: misc fixes for new default standalone build
Date: Thu, 13 Nov 2025 14:43:05 +0000
Message-ID: <461265.c3528148541@nixpkgs.nixlore.dev>
In-Reply-To: <461265@nixpkgs.nixlore.dev>
References: <461265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461265#issuecomment-3528148541
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding of this migration is that we probably want to keep patching `$out/share` files as long as they exist. Thoughts?

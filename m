From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rbw: 1.13.2 -> 1.14.1
Date: Wed, 03 Sep 2025 12:42:22 +0000
Message-ID: <439573.c3249093585@nixpkgs.nixlore.dev>
In-Reply-To: <439573@nixpkgs.nixlore.dev>
References: <439573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439573#issuecomment-3249093585
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Technically you should add your maintainer entry *before* adding yourself as a maintainer. Otherwise it's an eval failure on the bump itself. @jasonxue1 can you reorder the commits?

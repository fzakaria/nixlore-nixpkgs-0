From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omp: 19.4.0 -> 19.4.1
Date: Wed, 02 Dec 2026 14:48:02 +0000
Message-ID: <596386.c7349159612@nixpkgs.nixlore.dev>
In-Reply-To: <596386@nixpkgs.nixlore.dev>
References: <596386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596386#issuecomment-7349159612
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also noticed we were building a node_modules that wasn't compatible across linux and darwin. Should be fixed now.

From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: replace `git` with `gitMinimal`
Date: Sat, 15 Nov 2025 22:09:08 +0000
Message-ID: <461965.c3536960700@nixpkgs.nixlore.dev>
In-Reply-To: <461965@nixpkgs.nixlore.dev>
References: <461965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461965#issuecomment-3536960700
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK. Sent the PR deleting the `git` dependency here: https://github.com/NixOS/nixpkgs/pull/462056

I am not sure there's a lot of value in merging this now, only to remove the dependency later. But I guess it doesn't make it worse and has low number of rebuilds, so I'm ok with it.

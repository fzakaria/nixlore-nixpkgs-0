From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libffi: link tsan tests with pthread library on FreeBSD
Date: Sat, 01 Nov 2025 16:33:28 +0000
Message-ID: <457372.c3476542375@nixpkgs.nixlore.dev>
In-Reply-To: <457372@nixpkgs.nixlore.dev>
References: <457372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457372#issuecomment-3476542375
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was under the impression that we did _not_ want to do that, since the PR is not finished and might be rebased and the commit might be garbage collected.

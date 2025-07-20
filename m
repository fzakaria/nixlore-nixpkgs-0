From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitleaks: 8.27.2 -> 8.28.0
Date: Sun, 20 Jul 2025 18:06:18 +0000
Message-ID: <426977.r3036112958@nixpkgs.nixlore.dev>
In-Reply-To: <426977@nixpkgs.nixlore.dev>
References: <426977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426977#pullrequestreview-3036112958
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested locally on x86_64-linux. I ran gitleaks on the nixpkgs repository, then ran it again, creating a JUnit report file.

Seems to be working as expected, LGTM.

Reviewed-by: jonhermansen <jonhermansen@users.noreply.github.com>

From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixVersions.nix_2_31: drop
Date: Mon, 19 Oct 2026 21:18:32 +0000
Message-ID: <576127.c6277537536@nixpkgs.nixlore.dev>
In-Reply-To: <576127@nixpkgs.nixlore.dev>
References: <576127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576127#issuecomment-6277537536
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle, I've sent the nix-heuristic-gc PR upstream. I'd like to catch 26.11 with this drop because we are past due on cleaning up old version. Switched to 2.35 because that fixes the darwin issues you've experienced.

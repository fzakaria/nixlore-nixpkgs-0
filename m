From: "dthelegend" <dthelegend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.keyutils: use debian source as github source has disappeared
Date: Sat, 14 Feb 2026 14:02:35 +0000
Message-ID: <470874.c3901967059@nixpkgs.nixlore.dev>
In-Reply-To: <470874@nixpkgs.nixlore.dev>
References: <470874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470874#issuecomment-3901967059
X-GitHub-Login: dthelegend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I wouldn't normally try to package something in such a state, but Udiskie depends on it (at least currently, I did the bare minimum and let the upstream maintainer know that this package's upstream has disappeared).

From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phira-unwrapped: fix build with sys libs
Date: Sun, 08 Nov 2026 01:18:44 +0000
Message-ID: <584732.r5815920422@nixpkgs.nixlore.dev>
In-Reply-To: <584732@nixpkgs.nixlore.dev>
References: <584732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584732#pullrequestreview-5815920422
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It's still necessary for Darwin that does not get zstd through gtk3 indirectly.

Reviewed-by: booxter <booxter@users.noreply.github.com>

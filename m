From: "3541" <3541@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_9: init at 9.0.1
Date: Sat, 14 Mar 2026 07:13:25 +0000
Message-ID: <476183.c4059885887@nixpkgs.nixlore.dev>
In-Reply-To: <476183@nixpkgs.nixlore.dev>
References: <476183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476183#issuecomment-4059885887
X-GitHub-Login: 3541
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased on 6829310, which should fix.

Also pulling in #489519 for consistency with `bazel_8`. I had already added `bash`, but not the comment from that PR, and python3 is new.

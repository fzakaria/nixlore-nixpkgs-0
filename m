From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemon-graph: fix build with GCC 15 and C++20
Date: Thu, 08 Jan 2026 08:41:17 +0000
Message-ID: <477756.c3722815154@nixpkgs.nixlore.dev>
In-Reply-To: <477756@nixpkgs.nixlore.dev>
References: <477756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477756#issuecomment-3722815154
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a different path now; just vendor the necessary patch from the OpenROAD fork.
I hope this is acceptible.
Since this is one of the last 7 PRs to merge Librelane, could you review, @eljamm @donn?

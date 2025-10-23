From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jart-jsoncpp: init at 0-unstable-2025-10-25
Date: Thu, 23 Oct 2025 15:54:52 +0000
Message-ID: <454770.c3437789437@nixpkgs.nixlore.dev>
In-Reply-To: <454770@nixpkgs.nixlore.dev>
References: <454770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454770#issuecomment-3437789437
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jart is double-conversion meant to be used separately?
if so ... maybe... but from what I can see it's a library purpose built for this package so I think it's OK to have here.

A nixpkgs package can generate multiple SOs within it; that's totally fine.

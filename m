From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pocket-casts: use electron_36
Date: Tue, 30 Sep 2025 16:14:13 +0000
Message-ID: <447494.c3352912335@nixpkgs.nixlore.dev>
In-Reply-To: <447494@nixpkgs.nixlore.dev>
References: <447494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447494#issuecomment-3352912335
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed the backport label because 25.05 still has version 0.10.3 of pocket-casts.
We'd have to backport https://github.com/NixOS/nixpkgs/pull/427691 first.

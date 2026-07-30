From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qdl: modernize
Date: Thu, 30 Jul 2026 17:25:10 +0000
Message-ID: <546054.c5134111208@nixpkgs.nixlore.dev>
In-Reply-To: <546054@nixpkgs.nixlore.dev>
References: <546054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546054#issuecomment-5134111208
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's an extra test/sanity check that the binary can actually run and reports the expected version. I've seen binaries in Nixpkgs before that segfault when ran, and this is an easy check against that

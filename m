From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: always include libc++ in the search path
Date: Mon, 29 Sep 2025 00:39:17 +0000
Message-ID: <445095.c3344475488@nixpkgs.nixlore.dev>
In-Reply-To: <445095@nixpkgs.nixlore.dev>
References: <445095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445095#issuecomment-3344475488
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the PR to use `-cxx-isystem`. Currently building up to Rust, but the bootstrap worked.

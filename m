From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-bindgen-unwrapped: use clang from rustc instead of rustPlatform
Date: Tue, 10 Nov 2026 15:05:39 +0000
Message-ID: <586150.r5844092244@nixpkgs.nixlore.dev>
In-Reply-To: <586150@nixpkgs.nixlore.dev>
References: <586150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586150#pullrequestreview-5844092244
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Yeah makes sense. Do you have an example of a package that was broken with this change? If so it would be nice to make a passthru test with it.

Reviewed-by: RossSmyth <RossSmyth@users.noreply.github.com>

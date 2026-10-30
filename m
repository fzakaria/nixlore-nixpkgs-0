From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libetebase: use libsodium over vendored version
Date: Fri, 30 Oct 2026 03:18:31 +0000
Message-ID: <571118.r5707695459@nixpkgs.nixlore.dev>
In-Reply-To: <571118@nixpkgs.nixlore.dev>
References: <571118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571118#pullrequestreview-5707695459
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

builds on staging-next, also built `kdePackages.kdepim-runtime` as a test. Works. ldd shows the new dep

Reviewed-by: RossSmyth <RossSmyth@users.noreply.github.com>

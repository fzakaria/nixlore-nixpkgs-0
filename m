From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: add options to accept empty segments in suffix and prefix
Date: Sun, 11 Oct 2026 16:10:31 +0000
Message-ID: <572812.rc4242256695@nixpkgs.nixlore.dev>
In-Reply-To: <572812.rc4241973614@nixpkgs.nixlore.dev>
References: <572812@nixpkgs.nixlore.dev> <572812.rc4241973614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572812#discussion_r4242256695
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh

Should be covered already by `'--prefix'*` already no?

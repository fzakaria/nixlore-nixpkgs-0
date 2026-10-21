From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud{33,34,35}: use symlink to cacerts instead of vendored bundle
Date: Wed, 21 Oct 2026 07:11:41 +0000
Message-ID: <576600.c6310269089@nixpkgs.nixlore.dev>
In-Reply-To: <576600@nixpkgs.nixlore.dev>
References: <576600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576600#issuecomment-6310269089
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We had this patching in the past, but like @ma27 said we now do it via a config option: https://github.com/NixOS/nixpkgs/pull/481911

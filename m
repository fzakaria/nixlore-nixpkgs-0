From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to proceed with ponyc
Date: Wed, 08 Jul 2026 21:05:22 +0000
Message-ID: <539080.c4919198236@nixpkgs.nixlore.dev>
In-Reply-To: <539080@nixpkgs.nixlore.dev>
References: <539080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539080#issuecomment-4919198236
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll start a _draft_ PR today against a snapshot of main.  I actually wrote one of the first drafts of the embedded linker logic so I'm very familiar with it.

The newest ponyc has some *really* nice new features, such as automatic compilation of C shims which makes for a very nice developer experience.

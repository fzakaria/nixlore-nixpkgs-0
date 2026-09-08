From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] woof-doom: 15.3.0 -> 16.0.0, modernize
Date: Tue, 08 Sep 2026 22:50:34 +0000
Message-ID: <561240.c5592959413@nixpkgs.nixlore.dev>
In-Reply-To: <561240@nixpkgs.nixlore.dev>
References: <561240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561240#issuecomment-5592959413
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the clarification. Did a quick test of wads with various music formats: IWADs with Brandon Blume FLAC pack, dbp36 for tracker. Everything's working as far as I can tell.

Removed `zlib` as I don't think it's needed.

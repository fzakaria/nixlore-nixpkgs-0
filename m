From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: use threaded ntl on darwin but patch to appease linker
Date: Tue, 28 Jul 2026 20:06:47 +0000
Message-ID: <546056.c5109105559@nixpkgs.nixlore.dev>
In-Reply-To: <546056@nixpkgs.nixlore.dev>
References: <546056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546056#issuecomment-5109105559
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO, this looks like the correct approach. Thanks a lot for investigating this further!

I think it's fine to merge it now, since we can always adopt upstream's suggestions in the future if they have any.

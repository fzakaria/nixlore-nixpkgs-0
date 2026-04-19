From: "midischwarz12" <midischwarz12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/services/service: add flags, flagFormat
Date: Sun, 19 Apr 2026 23:11:54 +0000
Message-ID: <509595.r4136678259@nixpkgs.nixlore.dev>
In-Reply-To: <509595@nixpkgs.nixlore.dev>
References: <509595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509595#pullrequestreview-4136678259
X-GitHub-Login: midischwarz12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Other than the requested changes, I think the idea of this is pretty good. In practice, the current cleanest method of doing this is with a wrapper. Being able to do this directly would be quite elegant.

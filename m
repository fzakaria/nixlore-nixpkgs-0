From: "alfarelcynthesis" <alfarelcynthesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tauon: 13.0.0 -> 14.0.0
Date: Sat, 21 Nov 2026 01:24:46 +0000
Message-ID: <586727.r6001768321@nixpkgs.nixlore.dev>
In-Reply-To: <586727@nixpkgs.nixlore.dev>
References: <586727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586727#pullrequestreview-6001768321
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks mostly fine, but I would like to clarify what role zeroconf is playing here. What purpose does adding it serve? Was it tested manually at all?

Side note
Probably best at this point to let this get merged, once things are cleared up, then to make a separate PR for 14.0.0.

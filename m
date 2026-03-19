From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.makeScope: allow overriding callPackage
Date: Thu, 19 Mar 2026 23:34:25 +0000
Message-ID: <500752.c4094172962@nixpkgs.nixlore.dev>
In-Reply-To: <500752@nixpkgs.nixlore.dev>
References: <500752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500752#issuecomment-4094172962
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i mean inheriting from self in a fixed point attrset is generally stupid but there was one case in nixpkgs (octave packages) so it might break stuff for people.

This is how I feel... but the release note seem so in the weeds that I hesitate to even draft it. I think I just want to merge this.

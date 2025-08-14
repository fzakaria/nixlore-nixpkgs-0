From: "booniepepper" <booniepepper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dt: 1.3.1-unstable-2024-07-16 -> 1.3.2
Date: Thu, 14 Aug 2025 03:02:39 +0000
Message-ID: <433537.c3186594757@nixpkgs.nixlore.dev>
In-Reply-To: <433537@nixpkgs.nixlore.dev>
References: <433537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433537#issuecomment-3186594757
X-GitHub-Login: booniepepper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the interest!

I'd prefer not to release this version. Version 1.3.2 of dt unfortunately had some changes intended for a 2.0 version sneak in and broke compatibility in some drastic ways from 1.x, so I deleted the release on the dt github project. At some point I will resolve all the things

Let me know if this is holding something else back (for example, if it holds back the removal of zig 0.12 from nixpkgs)

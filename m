From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: enable tlsdesc on i686, x86_64 linux
Date: Mon, 08 Jun 2026 19:51:47 +0000
Message-ID: <518519.c4652882205@nixpkgs.nixlore.dev>
In-Reply-To: <518519@nixpkgs.nixlore.dev>
References: <518519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518519#issuecomment-4652882205
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose we'll have to see if anything fails, and if so how other distros deal with it. Hopefully not too much, given that we already have CI for aarch64 with tlsdesc by default.

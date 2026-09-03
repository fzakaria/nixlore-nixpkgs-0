From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk3: fall back to packaged schemas for internal settings
Date: Thu, 03 Sep 2026 09:42:44 +0000
Message-ID: <507455.r5100060039@nixpkgs.nixlore.dev>
In-Reply-To: <507455@nixpkgs.nixlore.dev>
References: <507455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507455#pullrequestreview-5100060039
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can also confirm this fixes file picker issues I encountered with qdigidoc.

Would be great to land that. Some questions though, maybe we can reduce the amount of code a bit.

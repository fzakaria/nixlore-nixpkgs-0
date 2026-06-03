From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/91] home-assistant: 2026.5.4 -> 2026.6.0
Date: Wed, 03 Jun 2026 21:14:58 +0000
Message-ID: <527384.c4616775525@nixpkgs.nixlore.dev>
In-Reply-To: <527384@nixpkgs.nixlore.dev>
References: <527384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527384#issuecomment-4616775525
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that's worth the bother. We can make the call to skip over the number instead of artifically lowering it, when the result for master is the same.

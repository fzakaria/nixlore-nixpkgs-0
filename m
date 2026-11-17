From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: add support for native windows configuration
Date: Tue, 17 Nov 2026 19:11:01 +0000
Message-ID: <589616.r5944879798@nixpkgs.nixlore.dev>
In-Reply-To: <589616@nixpkgs.nixlore.dev>
References: <589616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589616#pullrequestreview-5944879798
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I do think we will someday want this, but right now we only have 2 types of Windows cross-compilation --- MinGW and CygWin. Both of those are already covered, so I am pretty sure this is just dead code.

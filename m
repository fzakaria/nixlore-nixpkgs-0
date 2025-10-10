From: "CrystalSplitter" <CrystalSplitter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aseprite: Fails to build on unstable due to TinyEXIF CMake Configuration Error
Date: Fri, 10 Oct 2025 21:12:12 +0000
Message-ID: <450572.c3392320492@nixpkgs.nixlore.dev>
In-Reply-To: <450572@nixpkgs.nixlore.dev>
References: <450572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450572#issuecomment-3392320492
X-GitHub-Login: CrystalSplitter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally, we would have bumped this to CMake Minimum version 3.10 rather than 3.5, but again, hoping that aseprite upstream fixes this in the long term before we hit this issue.

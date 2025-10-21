From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update arcan
Date: Tue, 21 Oct 2025 09:00:35 +0000
Message-ID: <436263.c3425513304@nixpkgs.nixlore.dev>
In-Reply-To: <436263@nixpkgs.nixlore.dev>
References: <436263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436263#issuecomment-3425513304
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the build logs:

> Compatibility with CMake < 3.10 will be removed from a future version of CMAKE

See https://github.com/NixOS/nixpkgs/issues/445447 for explanation of this issue, you can find many linked PRs there that fix this for other packages.

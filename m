From: "Daviey" <Daviey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libtins-4.5
Date: Thu, 09 Oct 2025 13:10:39 +0000
Message-ID: <450198.c3385808539@nixpkgs.nixlore.dev>
In-Reply-To: <450198@nixpkgs.nixlore.dev>
References: <450198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450198#issuecomment-3385808539
X-GitHub-Login: Daviey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've created PR #450277 that patches libtins to update the CMake minimum required version to 3.10. Also submitted an upstream PR: https://github.com/mfontanini/libtins/pull/553

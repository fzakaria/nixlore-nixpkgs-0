From: "Daviey" <Daviey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xss-lock
Date: Thu, 09 Oct 2025 13:22:10 +0000
Message-ID: <450274.c3385853130@nixpkgs.nixlore.dev>
In-Reply-To: <450274@nixpkgs.nixlore.dev>
References: <450274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450274#issuecomment-3385853130
X-GitHub-Login: Daviey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've created PR #450286 that patches xss-lock to update the CMake minimum required version to 3.10. Also submitted an upstream PR: https://github.com/xdbob/xss-lock/pull/3

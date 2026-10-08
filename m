From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sioyek: 2.0.0-unstable-2026-09-24 -> 2.0.0-unstable-2026-10-07
Date: Thu, 08 Oct 2026 19:26:53 +0000
Message-ID: <571659.r5461819533@nixpkgs.nixlore.dev>
In-Reply-To: <571659@nixpkgs.nixlore.dev>
References: <571659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571659#pullrequestreview-5461819533
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

postInstall needs to be updated, some part of it is now handled by cmake.

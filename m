From: "gracicot" <gracicot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vcpkg-tool: 2025-12-16 -> 2026-07-27, vcpkg: 2026.06.24 -> 2026.07.29
Date: Thu, 10 Sep 2026 14:15:53 +0000
Message-ID: <552097.c5620127435@nixpkgs.nixlore.dev>
In-Reply-To: <552097@nixpkgs.nixlore.dev>
References: <552097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552097#issuecomment-5620127435
X-GitHub-Login: gracicot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @h7x4, I think we can mark this PR as ready to merge as CMake has been updated. I tested on MacOS and it works without vcpkg attempting to download CMake, and vcpkg is able to install packages.

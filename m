From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] discord-rpc: fix build with CMake 4; various: disable discord-rpc
Date: Tue, 07 Oct 2025 12:12:03 +0000
Message-ID: <449212.r3309823987@nixpkgs.nixlore.dev>
In-Reply-To: <449212@nixpkgs.nixlore.dev>
References: <449212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449212#pullrequestreview-3309823987
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`openrct2` is still failing, but that's because of `innoextract`. https://github.com/NixOS/nixpkgs/pull/449252 should address

Reviewed-by: keenanweaver <keenanweaver@users.noreply.github.com>

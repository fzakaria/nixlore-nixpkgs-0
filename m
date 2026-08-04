From: "gracicot" <gracicot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcpkg: 2026.06.24 -> 2026.10.16
Date: Tue, 04 Aug 2026 13:36:57 +0000
Message-ID: <548299.c5179830581@nixpkgs.nixlore.dev>
In-Reply-To: <548299@nixpkgs.nixlore.dev>
References: <548299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548299#issuecomment-5179830581
X-GitHub-Login: gracicot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version of vcpkg depends on [this specific commit](https://github.com/microsoft/vcpkg-tool/pull/2067) from a future version of vcpkg-tool. We need to either wait for the version or patch the existing vcpkg-tool.

From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] alps: 2022-10-18 -> 1
Date: Tue, 16 Jun 2026 10:05:04 +0000
Message-ID: <529858.c4717337634@nixpkgs.nixlore.dev>
In-Reply-To: <529858@nixpkgs.nixlore.dev>
References: <529858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529858#issuecomment-4717337634
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be normal as aarch64-linux runners doesn't support KVM out of the box.  There are other similar cases like https://github.com/NixOS/nixpkgs/pull/509812.

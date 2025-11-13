From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: 0.9.8 -> 0.9.9
Date: Thu, 13 Nov 2025 04:34:36 +0000
Message-ID: <461134.r3457302088@nixpkgs.nixlore.dev>
In-Reply-To: <461134@nixpkgs.nixlore.dev>
References: <461134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461134#pullrequestreview-3457302088
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Your PR text indicates that you have updated uv-build as well, but since #457247, they are built separately.
Otherwise LGTM, we don't need to bump the build system.

Reviewed-by: bengsparks <bengsparks@users.noreply.github.com>

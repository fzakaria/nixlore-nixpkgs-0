From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.rocm-device-libs: cmake 4 compat by applying upstream patch
Date: Thu, 18 Sep 2025 18:30:08 +0000
Message-ID: <443947.r3241428688@nixpkgs.nixlore.dev>
In-Reply-To: <443947@nixpkgs.nixlore.dev>
References: <443947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443947#pullrequestreview-3241428688
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. Yeah, it wasn’t clear to me what they were doing in that file that actually required the old policy. But this surely beats a broken build.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>

From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gst_all_1.gstreamermm: modernize
Date: Sat, 21 Nov 2026 16:02:32 +0000
Message-ID: <588851.c7065334233@nixpkgs.nixlore.dev>
In-Reply-To: <588851@nixpkgs.nixlore.dev>
References: <588851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588851#issuecomment-7065334233
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Optional additional improvements: change to `finalAttrs`, replace `pname` in url with the literal package name, add `pkgConfigModules` / `testMetaPkgConfig`.

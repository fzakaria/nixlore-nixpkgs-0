From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] everforest-gtk-theme: 0-unstable-2025-10-15 -> 0-unstable-2025-10-23
Date: Mon, 12 Jan 2026 01:39:01 +0000
Message-ID: <479204.c3736618777@nixpkgs.nixlore.dev>
In-Reply-To: <479204@nixpkgs.nixlore.dev>
References: <479204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479204#issuecomment-3736618777
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the only thing I'm unsure of in this PR is whether the gtk icon cache should be updated using both gtk3 and gtk4, only gtk3 or only gtk4 - if anyone knows what should be done please let me know, currently this follows what most packages I found in nixpkgs do (only gtk3)

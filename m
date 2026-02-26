From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.yt-dlp: exclude secretstorage dependency on Darwin
Date: Thu, 26 Feb 2026 10:51:56 +0000
Message-ID: <493943.c3965807353@nixpkgs.nixlore.dev>
In-Reply-To: <493943@nixpkgs.nixlore.dev>
References: <493943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493943#issuecomment-3965807353
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yt-dlp seems to build again, not sure about those other dependencies. Did they break because they got their dependencies implicitly from yt-dlp and need fixing now?

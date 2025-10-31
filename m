From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wash-cli: 0.39.0 -> 1.0.0-beta.10
Date: Fri, 31 Oct 2025 09:05:31 +0000
Message-ID: <457188.c3472005013@nixpkgs.nixlore.dev>
In-Reply-To: <457188@nixpkgs.nixlore.dev>
References: <457188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457188#issuecomment-3472005013
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linux build failing because of some tests, checking which need to be skipped here in addition

Edit: fixed, only one other test that tried to download things from the internet

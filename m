From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] curlMinimal: 8.20.0 -> 8.21.0
Date: Thu, 25 Jun 2026 03:12:35 +0000
Message-ID: <534906.c4795482183@nixpkgs.nixlore.dev>
In-Reply-To: <534906@nixpkgs.nixlore.dev>
References: <534906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534906#issuecomment-4795482183
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As far as I can tell this update should fix [Nheko-Reborn/nheko#2054](https://github.com/Nheko-Reborn/nheko/issues/2054) and remove the need for manual downgrading to 8.19.0

That one was technically fixed in https://github.com/NixOS/nixpkgs/pull/522574, but it hasn't reached unstable yet. It has reached 26.05 though, so a downgrade shouldn't be needed there.

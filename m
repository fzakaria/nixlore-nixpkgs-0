From: "BaconCondensate" <BaconCondensate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: monado: segfault on startup
Date: Sun, 14 Sep 2025 09:55:51 +0000
Message-ID: <439075.c3289406975@nixpkgs.nixlore.dev>
In-Reply-To: <439075@nixpkgs.nixlore.dev>
References: <439075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439075#issuecomment-3289406975
X-GitHub-Login: BaconCondensate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Scrumplex I think disabling opencv outright means that basalt-monado will be broken, which breaks SLAM tracking on WMR

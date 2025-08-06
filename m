From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-authentication-service: 0.19.0 -> 0.20.0
Date: Wed, 06 Aug 2025 11:30:37 +0000
Message-ID: <431271.c3159779257@nixpkgs.nixlore.dev>
In-Reply-To: <431271@nixpkgs.nixlore.dev>
References: <431271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431271#issuecomment-3159779257
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin build failures are related to `open-policy-agent` tests failing, looks like a known issue: https://github.com/NixOS/nixpkgs/pull/430408#issuecomment-3146878082

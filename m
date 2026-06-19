From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scarab: 2.6.0.0 -> 2.7.0.0
Date: Fri, 19 Jun 2026 18:44:28 +0000
Message-ID: <476404.c4753985364@nixpkgs.nixlore.dev>
In-Reply-To: <476404@nixpkgs.nixlore.dev>
References: <476404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476404#issuecomment-4753985364
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this broke the display scaling functionality - it no longer scales to fit the DPI, nor with `AVALONIA_GLOBAL_SCALE_FACTOR`,

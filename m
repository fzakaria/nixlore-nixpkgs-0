From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request: Deprecate botan2
Date: Tue, 14 Oct 2025 08:26:15 +0000
Message-ID: <445861.c3400689346@nixpkgs.nixlore.dev>
In-Reply-To: <445861@nixpkgs.nixlore.dev>
References: <445861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445861#issuecomment-3400689346
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A patch for monotone to use botan3 would be ideal. botan2 is increasingly becoming more of a liability than asset. We should probably already mark it insecure because we don't include some of the patches other distros do.

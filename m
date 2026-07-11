From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arandr: fix build
Date: Sat, 11 Jul 2026 09:41:40 +0000
Message-ID: <540391.r4677408138@nixpkgs.nixlore.dev>
In-Reply-To: <540391@nixpkgs.nixlore.dev>
References: <540391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540391#pullrequestreview-4677408138
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the fix, I agree a comment on the patch would be nice. Fetching it from gentoo instead could be cleaner plus it conditionally supports the old empty `pass` function body if that works, not sure if it's beneficial to us.

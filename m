From: "Kruziikrel13" <Kruziikrel13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] grayjay: unvendor and aarch64 support; curl-impersonate[Full]: add support for optional features/init
Date: Sat, 25 Jul 2026 22:33:51 +0000
Message-ID: <545422.c5080859544@nixpkgs.nixlore.dev>
In-Reply-To: <545422@nixpkgs.nixlore.dev>
References: <545422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545422#issuecomment-5080859544
X-GitHub-Login: Kruziikrel13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Able to go through the checklist at the top and tick off the stuff you have checked?

Built and ran on aarch64 presumably?

I think the changes to curl-impersonate should be split out into a separate PR. That this one is dependent upon. To keep package changes per PR transparent.

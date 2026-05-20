From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/92] vimPlugins.{BufOnly-vim, caw-vim, colorizer, Colour-Sampler-Pack, ...}: override license
Date: Wed, 20 May 2026 09:48:42 +0000
Message-ID: <522003.c4496964849@nixpkgs.nixlore.dev>
In-Reply-To: <522003@nixpkgs.nixlore.dev>
References: <522003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522003#issuecomment-4496964849
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * `cmdalias-vim`: It referenced http://www.gnu.org/copyleft/gpl.txt, per Wayback Machine, during [2003-04-01](https://web.archive.org/web/20030401205833/http://www.gnu.org/copyleft/gpl.txt) and [2004-04-10](https://web.archive.org/web/20040110042845/http://www.gnu.org/copyleft/gpl.txt) the page points to the license text of GPL2 (NOTE: I can't access [www.gnu.org](http://www.gnu.org) currently so recheck is needed), so maybe [`GPL-2.0`](https://spdx.org/licenses/GPL-2.0.html)?

https://web.archive.org/web/20260426003052/http://www.gnu.org/copyleft/gpl.txt
> Loading...
>
> http://www.gnu.org/copyleft/gpl.txt |
>	    00:30:52 April 26, 2026
>
> Got an HTTP 302 response at crawl time
>
> Redirecting to...
>
> http://www.gnu.org/licenses/gpl-3.0.txt

It redirects now to gpl3. I think one could argue it's gpl2Plus. But the text itself does not say gpl2+.

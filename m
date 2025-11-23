From: "WeetHet" <WeetHet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk4: enable vulkan support on darwin
Date: Sun, 23 Nov 2025 15:07:58 +0000
Message-ID: <462017.c3568052786@nixpkgs.nixlore.dev>
In-Reply-To: <462017@nixpkgs.nixlore.dev>
References: <462017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462017#issuecomment-3568052786
X-GitHub-Login: WeetHet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm still not sure if moltenvk has to be added to closure, as the document suggests `vulkan-loader` is enough? Maybe you should put moltenvk in some standard path?

Yeah, I verified and moltenvk is not needed

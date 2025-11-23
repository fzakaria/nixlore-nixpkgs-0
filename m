From: "WeetHet" <WeetHet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk4: enable vulkan support on darwin
Date: Sun, 23 Nov 2025 16:19:25 +0000
Message-ID: <462017.c3568121457@nixpkgs.nixlore.dev>
In-Reply-To: <462017@nixpkgs.nixlore.dev>
References: <462017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462017#issuecomment-3568121457
X-GitHub-Login: WeetHet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> All right. I feel that if it has noticeable problems in use, supporting it may not bring much benefit. Perhaps we can re-evaluate its feasibility at some later point in time. As far as I can check, GTK4 in brew and macports don't have vulkan-loader included.

The app I'm building doesn't experience the same visual glitches so it would be useful to have vulkan

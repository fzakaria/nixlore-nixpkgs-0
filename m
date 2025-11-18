From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 25.2.6 -> 25.3.0
Date: Tue, 18 Nov 2025 07:29:01 +0000
Message-ID: <461866.c3545890535@nixpkgs.nixlore.dev>
In-Reply-To: <461866@nixpkgs.nixlore.dev>
References: <461866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461866#issuecomment-3545890535
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are more reports of crashing firefoxes (on Arch with Intel graphics): https://gitlab.freedesktop.org/mesa/mesa/-/issues/14312

NixOS user with AMD graphics: https://crash-stats.mozilla.org/report/index/b0976a91-66ae-47ce-80b4-a64620251118

OpenSuse user with Intel graphics: https://crash-stats.mozilla.org/report/index/4fcdbf88-a682-4f0f-b2fa-a8cd50251117

And 82 crashes from (based on RAM size at least 3 distinct) NixOS Asahi users.

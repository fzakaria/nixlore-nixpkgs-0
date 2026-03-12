From: "vancluever" <vancluever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] egl-wayland2: init at 1.0.1
Date: Thu, 12 Mar 2026 16:22:20 +0000
Message-ID: <497342.c4048103483@nixpkgs.nixlore.dev>
In-Reply-To: <497342@nixpkgs.nixlore.dev>
References: <497342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497342#issuecomment-4048103483
X-GitHub-Login: vancluever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ccicnce113424 thank you! I think that looks good assuming that Nvidia doesn't just actually fix things and given that all the ICDs are running under the assumption that the order is functioning as expected. Have you checked the layout to make sure it looks right? I'm assuming that the module is probably quite tough to actually write tests for given its nature...

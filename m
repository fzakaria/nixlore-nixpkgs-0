From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chipass: init at 2026.09.0
Date: Sun, 13 Sep 2026 14:37:59 +0000
Message-ID: <562875.c5653929416@nixpkgs.nixlore.dev>
In-Reply-To: <562875@nixpkgs.nixlore.dev>
References: <562875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562875#issuecomment-5653929416
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built and ran the flatpak from the repo and it doesn't have the same issue (it just looks like KeepassXC in the screenshot above). There is very little difference between the packaging code for KeepassXC and ChiPass, so I'm not sure where the issue is. It could be related to the Qt6 migration, but I'm not sure how to figure that out.

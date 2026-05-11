From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [25.11] istioctl: 1.28.0 -> 1.28.6
Date: Mon, 11 May 2026 18:36:59 +0000
Message-ID: <518708.c4423682694@nixpkgs.nixlore.dev>
In-Reply-To: <518708@nixpkgs.nixlore.dev>
References: <518708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518708#issuecomment-4423682694
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can also target 1.28.6 if that's preferred though.

Looking at the upgrade guide there are some behavior changes and they changed a bunch of defaults. It would probably be best to keep 25.11 on the 1.28.x branch.

https://istio.io/latest/news/releases/1.29.x/announcing-1.29/upgrade-notes/

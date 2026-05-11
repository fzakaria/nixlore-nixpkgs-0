From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [25.11] istioctl: 1.28.0 -> 1.28.6
Date: Mon, 11 May 2026 18:45:38 +0000
Message-ID: <518708.c4423762821@nixpkgs.nixlore.dev>
In-Reply-To: <518708@nixpkgs.nixlore.dev>
References: <518708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518708#issuecomment-4423762821
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking at the upgrade guide there are some behavior changes and they changed a bunch of defaults. It would probably be best to keep 25.11 on the 1.28.x branch.
> 
> https://istio.io/latest/news/releases/1.29.x/announcing-1.29/upgrade-notes/

I don't think the ctl is really affected by this, but since the version is still getting security updates it's best to play it safe.

From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geos: 3.14.1 -> 3.15.1
Date: Thu, 15 Oct 2026 15:53:39 +0000
Message-ID: <572832.c6196308658@nixpkgs.nixlore.dev>
In-Reply-To: <572832@nixpkgs.nixlore.dev>
References: <572832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572832#issuecomment-6196308658
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, sorry forgot to push. But currently postgis (and others, like geopandas) doesn't build with geos 3.15.0, which is a bit concerning. The amount of failing packages is not big, but there are important ones in it.

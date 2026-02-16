From: "LorenzBischof" <LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/umap: init
Date: Mon, 16 Feb 2026 21:47:06 +0000
Message-ID: <462231.c3910643250@nixpkgs.nixlore.dev>
In-Reply-To: <462231@nixpkgs.nixlore.dev>
References: <462231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462231#issuecomment-3910643250
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will probably switch back to running `collectstatic` at service initialisation. See https://github.com/umap-project/umap/issues/2678 and https://docs.umap-project.org/en/stable/config/customize/ Does anyone have a better idea?

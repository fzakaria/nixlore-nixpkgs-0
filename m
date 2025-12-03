From: "Gleydar" <Gleydar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: emacsPackages.org
Date: Wed, 03 Dec 2025 14:46:11 +0000
Message-ID: <467491.c3607217072@nixpkgs.nixlore.dev>
In-Reply-To: <467491@nixpkgs.nixlore.dev>
References: <467491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467491#issuecomment-3607217072
X-GitHub-Login: Gleydar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very strange - I thought I traced the build failure to the right package, but it could very well be that this is because of `emacsPackages.org-pdftools`. 
Do you know by heart if packages can specify dependencies with different versions? My nixpkgs version is definitely up to date

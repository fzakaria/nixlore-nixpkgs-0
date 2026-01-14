From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.betterproto: disable broken tests on python 3.14
Date: Wed, 14 Jan 2026 01:41:56 +0000
Message-ID: <479901.c3747306753@nixpkgs.nixlore.dev>
In-Reply-To: <479901@nixpkgs.nixlore.dev>
References: <479901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479901#issuecomment-3747306753
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build issues due to `sigstore` dependency issue, fixed: #479704 and other builds depend on it.

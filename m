From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fontfeatures: 1.9.0 -> 1.10.2
Date: Fri, 20 Nov 2026 23:36:46 +0000
Message-ID: <591004.r6000831486@nixpkgs.nixlore.dev>
In-Reply-To: <591004@nixpkgs.nixlore.dev>
References: <591004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591004#pullrequestreview-6000831486
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

No upstream release notes, and the diff is fairly large because upstream decided to re-Black everything unfortunately... but judging by the commit log there does not seem to be intended API changes or other backwards incompatibilities.

https://github.com/simoncozens/fontFeatures/compare/v1.9.0...v1.10.2

Reviewed-by: danc86 <danc86@users.noreply.github.com>

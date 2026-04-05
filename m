From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmtk: fix build with cmake 4
Date: Sun, 05 Apr 2026 04:27:59 +0000
Message-ID: <488619.c4188251372@nixpkgs.nixlore.dev>
In-Reply-To: <488619@nixpkgs.nixlore.dev>
References: <488619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488619#issuecomment-4188251372
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this PR! But I agree with Sigmanificient: I don't think this package should be kept. (Indeed, the fact that no one has complained that the package is broken implies to me that no one is using this package. I don't think it's a good use of resources to maintain userless packages!)

Filed #506861

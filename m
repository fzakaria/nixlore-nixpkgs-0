From: "StarryReverie" <StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 1.1.14 -> 1.1.20
Date: Thu, 15 Jan 2026 02:31:42 +0000
Message-ID: <479993.c3752595836@nixpkgs.nixlore.dev>
In-Reply-To: <479993@nixpkgs.nixlore.dev>
References: <479993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479993#issuecomment-3752595836
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's weird that the build still failed with `error: Invalid DNS result order`, caused by `models-dev`. Is this an expected result? I found that `models-dev` also failed in https://github.com/NixOS/nixpkgs/pull/479617.

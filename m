From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] various: migrate qt6 packages to finalAttrs
Date: Thu, 12 Feb 2026 17:28:49 +0000
Message-ID: <479513.c3892318104@nixpkgs.nixlore.dev>
In-Reply-To: <479513@nixpkgs.nixlore.dev>
References: <479513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479513#issuecomment-3892318104
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Where did the `backintime-qt` changes mentioned in the description go? And there was just a [new release](https://github.com/bit-team/backintime/releases/tag/v1.6.1) for backintime; I prefer to do these cosmetic changes with an update to reduce noise. Please submit a PR updating backintime and do these changes there (without `tipp10`), and I'd be happy to review it. I can also update it myself.

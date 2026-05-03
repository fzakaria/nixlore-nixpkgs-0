From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xsimd: 13.2.0 -> 14.2.0
Date: Sun, 03 May 2026 07:39:19 +0000
Message-ID: <472110.c4365671678@nixpkgs.nixlore.dev>
In-Reply-To: <472110@nixpkgs.nixlore.dev>
References: <472110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472110#issuecomment-4365671678
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On branch `master`, on all 4 platforms, I tested the build of: xsimd 14.2.0 and tested that `scipy` (directly dependent package) builds with it. All builds were successful. Hence I'm merging.

I decided to do squash some of the changes to a single version bump. The details of the state of the PR in between will probably won't be of any benefit to anyone.

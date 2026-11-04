From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_testing: 7.3-rc7 -> 7.4-rc1
Date: Wed, 04 Nov 2026 03:55:45 +0000
Message-ID: <582894.c6622111700@nixpkgs.nixlore.dev>
In-Reply-To: <582894@nixpkgs.nixlore.dev>
References: <582894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582894#issuecomment-6622111700
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This kernel removed the old binderfs, so no more `ANDROID_BINDER_IPC` + `ANDROID_BINDERFS` -- only `ANDROID_BINDER_IPC_RUST` now :crab: :crab: :crab:

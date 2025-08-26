From: "freerig" <freerig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotdl: 4.2.11 -> 4.4.1
Date: Tue, 26 Aug 2025 22:59:23 +0000
Message-ID: <431653.c3225991946@nixpkgs.nixlore.dev>
In-Reply-To: <431653@nixpkgs.nixlore.dev>
References: <431653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431653#issuecomment-3225991946
X-GitHub-Login: freerig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to build without `nativeCheckInputs`, `preCheck`, `disabledTestPaths` and `disabledTests`, idk if they are still needed.

From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wleave: add updateScript; 0.5.1 -> 0.6.2
Date: Mon, 08 Sep 2025 22:13:08 +0000
Message-ID: <441309.r3198343474@nixpkgs.nixlore.dev>
In-Reply-To: <441309@nixpkgs.nixlore.dev>
References: <441309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441309#pullrequestreview-3198343474
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Builds fine but running fails with
```
Error:   × Failed to find the configuration file layout in the search path
```
which is not the case for the previous version. Or is this intended behavior?

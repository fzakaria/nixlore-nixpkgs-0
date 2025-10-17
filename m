From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] capstone_4, edb: fix build failure with cmake 4
Date: Fri, 17 Oct 2025 17:46:12 +0000
Message-ID: <452783.c3416511052@nixpkgs.nixlore.dev>
In-Reply-To: <452783@nixpkgs.nixlore.dev>
References: <452783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452783#issuecomment-3416511052
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The question must be raised - is there any need for `capstone_4` any more? It's only reverse dependencies seem to be its own python library.

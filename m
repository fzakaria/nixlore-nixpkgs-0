From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edname: 1.0.1 -> 1.0.2
Date: Mon, 15 Dec 2025 19:15:14 +0000
Message-ID: <470954.r3579723750@nixpkgs.nixlore.dev>
In-Reply-To: <470954@nixpkgs.nixlore.dev>
References: <470954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470954#pullrequestreview-3579723750
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `finalAttrs` instead of `rec` would make it nicer for overriding later.

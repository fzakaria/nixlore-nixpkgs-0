From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] fetchDenoDeps: init
Date: Tue, 09 Dec 2025 21:48:30 +0000
Message-ID: <453904.r3559847693@nixpkgs.nixlore.dev>
In-Reply-To: <453904@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904#pullrequestreview-3559847693
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Great start! Need a little clean-up. Message me on Matrix and I'll reply (eventually) if you want any help. You can also take a look at other uses of `extendMkDerivation` with the buildRustPackage builder, the idris2 builder, the go builder, fetchgit, and others around the repo.

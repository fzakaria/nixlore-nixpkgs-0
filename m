From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: fix eval for native LLVM
Date: Sun, 23 Nov 2025 11:39:33 +0000
Message-ID: <463361.r3497675943@nixpkgs.nixlore.dev>
In-Reply-To: <463361@nixpkgs.nixlore.dev>
References: <463361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463361#pullrequestreview-3497675943
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this does fix eval. I am building my toy VM against this just to see how far i get. I don't feel confident approving this, stdenv is a bit out of my expertise, but this does look useful

From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: add rocm support
Date: Wed, 02 Sep 2026 15:59:51 +0000
Message-ID: <558804.c5512466806@nixpkgs.nixlore.dev>
In-Reply-To: <558804@nixpkgs.nixlore.dev>
References: <558804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558804#issuecomment-5512466806
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You think we should define a local scope?

Definitely not if you ask me. A user reading the code should figure that out by reading the default `config.rocmSupport` value.

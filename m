From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: use the -baseline upstream build for older CPUs without AVX2
Date: Wed, 29 Jul 2026 14:46:37 +0000
Message-ID: <547108.c5119353203@nixpkgs.nixlore.dev>
In-Reply-To: <547108@nixpkgs.nixlore.dev>
References: <547108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547108#issuecomment-5119353203
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldnt this just slow Bun down when running on CPUs with AVX2 support?

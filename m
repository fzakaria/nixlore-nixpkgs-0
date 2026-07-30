From: "timedoutuk" <timedoutuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-continuwuity: 26.7.1 -> 26.7.2
Date: Thu, 30 Jul 2026 18:36:46 +0000
Message-ID: <547486.c5134837570@nixpkgs.nixlore.dev>
In-Reply-To: <547486@nixpkgs.nixlore.dev>
References: <547486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547486#issuecomment-5134837570
X-GitHub-Login: timedoutuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The security fix is particularly relevant to multi-user deployments. The other important fix is the redaction fix, which is what triggered the release. The other bugfix is mostly just an optimisation that was accidentally dropped previously, so not important

From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak: 26.6.4 -> 26.7.0
Date: Tue, 14 Jul 2026 03:33:18 +0000
Message-ID: <540099.r4690652035@nixpkgs.nixlore.dev>
In-Reply-To: <540099@nixpkgs.nixlore.dev>
References: <540099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540099#pullrequestreview-4690652035
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nixosTests.keycloak` failures are unrelated, `keycloak-discord` and `keycloak-metrics-spi` fail to build. also looks like nixpkgs-vet had a transient error, LGTM

Reviewed-by: ap-1 <ap-1@users.noreply.github.com>

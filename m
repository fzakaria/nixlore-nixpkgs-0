From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginxModules.njs,nixosTests.nginx-njs: support qjs
Date: Tue, 24 Feb 2026 03:16:34 +0000
Message-ID: <493369.c3948666883@nixpkgs.nixlore.dev>
In-Reply-To: <493369@nixpkgs.nixlore.dev>
References: <493369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493369#issuecomment-3948666883
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/bellard/quickjs/pull/483

This PR fixes the security issue. Once merged upstream, we can update quickjs to the latest revision and remove the warning. It is currently awaiting review.

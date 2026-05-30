From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] python3: 3.13 -> 3.14
Date: Sat, 30 May 2026 00:22:35 +0000
Message-ID: <521373.c4580866036@nixpkgs.nixlore.dev>
In-Reply-To: <521373@nixpkgs.nixlore.dev>
References: <521373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521373#issuecomment-4580866036
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating pytest-asyncio late in the cycle is always annoying. I think it broke

- google-cloud-iam
- google-cloud-artifact-registry
- google-cloud-kms

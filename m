From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyamg: fix build
Date: Wed, 25 Mar 2026 00:57:41 +0000
Message-ID: <502994.c4122423296@nixpkgs.nixlore.dev>
In-Reply-To: <502994@nixpkgs.nixlore.dev>
References: <502994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502994#issuecomment-4122423296
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't have access to a device with darwin to test the build failure, unfortunately. The fact it works on python13 but not python14 suggests something funny might be happening with the darwin python infrastructure?

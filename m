From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnumake: "No impure bin sh" patch breaks usage with scripts without a shebang
Date: Wed, 31 Dec 2025 19:18:21 +0000
Message-ID: <475670.c3702745195@nixpkgs.nixlore.dev>
In-Reply-To: <475670@nixpkgs.nixlore.dev>
References: <475670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475670#issuecomment-3702745195
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Surprising this was present for so long! Fix in #475699.

From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: 2.5.7 -> 2.5.9
Date: Wed, 22 Oct 2025 20:43:56 +0000
Message-ID: <453099.c3434146011@nixpkgs.nixlore.dev>
In-Reply-To: <453099@nixpkgs.nixlore.dev>
References: <453099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453099#issuecomment-3434146011
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hraban is there any way we could isolate and disable the failing tests for sbcl-2.5.7 on aarch64-darwin? A significant number of python packages depend on it.

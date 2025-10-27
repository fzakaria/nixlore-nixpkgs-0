From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: remove pie from hardeningDisable
Date: Mon, 27 Oct 2025 07:05:30 +0000
Message-ID: <456020.c3449801193@nixpkgs.nixlore.dev>
In-Reply-To: <456020@nixpkgs.nixlore.dev>
References: <456020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456020#issuecomment-3449801193
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Job logs say that eval on the merge commit succeeds, but eval on the *target* commit fails. So this fixes it.

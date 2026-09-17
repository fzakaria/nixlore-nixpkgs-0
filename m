From: "JasmineLowen" <JasmineLowen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PULL_REQUEST_TEMPLATE: add a note to the PR template to not remove even the empty template
Date: Thu, 17 Sep 2026 06:17:33 +0000
Message-ID: <563878.c5709845822@nixpkgs.nixlore.dev>
In-Reply-To: <563878@nixpkgs.nixlore.dev>
References: <563878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563878#issuecomment-5709845822
X-GitHub-Login: JasmineLowen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additional motivation and context: The author of the PR removed the template in another PR not knowing that it makes reviewing harder for other people, c.f. https://github.com/NixOS/nixpkgs/pull/563544#issuecomment-5687369263

The change is supposed to prevent similar situations where people misinterpret the existing template comment.

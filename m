From: "Tyler-Hardin" <Tyler-Hardin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goose-cli: 1.19.1 -> 1.23.2
Date: Sun, 08 Feb 2026 15:17:32 +0000
Message-ID: <488307.c3867387673@nixpkgs.nixlore.dev>
In-Reply-To: <488307@nixpkgs.nixlore.dev>
References: <488307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488307#issuecomment-3867387673
X-GitHub-Login: Tyler-Hardin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We usually need to wait for the aarch and darwin tests to finish because they can have different test failures. If you want to speed the process along, you could use nixpkgs-review-gha. If you decide to do so and they succeed, ping me and I'll approve asap.

From: "joaosreis" <joaosreis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: add passthru.tests.withCheck derivation for glibc tests
Date: Thu, 08 Oct 2026 17:17:55 +0000
Message-ID: <565558.c6065245482@nixpkgs.nixlore.dev>
In-Reply-To: <565558@nixpkgs.nixlore.dev>
References: <565558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565558#issuecomment-6065245482
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some tests were expected to fail without the changes in #565505. The update to 2.44 introduced new tests that are failing now. I will check those and get back with an update.

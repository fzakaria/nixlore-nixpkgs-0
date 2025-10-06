From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] various: remove unused definitions and let bindings with nixf-diagnose
Date: Mon, 06 Oct 2025 16:07:10 +0000
Message-ID: <448958.c3372517082@nixpkgs.nixlore.dev>
In-Reply-To: <448958@nixpkgs.nixlore.dev>
References: <448958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448958#issuecomment-3372517082
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I am not going to review PRs that are either:
- incomplete, thus not enabling any new nixf-diagnose rules, or
- not auto-generated and reproducible so, aka in this case via `--auto-fix` of nixf-diagnose.

To be clear: A PR should be both.

Refactor PRs like these are a waste of time for everybody involved, imho.

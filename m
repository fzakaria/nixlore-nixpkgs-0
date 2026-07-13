From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wizer: 10.0.0 -> 11.0.3
Date: Mon, 13 Jul 2026 18:31:42 +0000
Message-ID: <523440.c4961296723@nixpkgs.nixlore.dev>
In-Reply-To: <523440@nixpkgs.nixlore.dev>
References: <523440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523440#issuecomment-4961296723
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 523440 --package wizer.tests --package wizer`
Commit: `85520ce660d848520ee77ac6db2e2a09917fab2d`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- wizer.tests.version

  :white_check_mark: 1 package built:

- wizer

---

Error logs: `x86_64-linux`

wizer.tests.version
<pre>wizer --version returned a non-zero exit code.
error: unexpected argument &#x27;--version&#x27; found

  tip: to pass &#x27;--version&#x27; as a value, use &#x27;-- --version&#x27;

Usage: wizer [OPTIONS] [INPUT]

For more information, try &#x27;--help&#x27;.</pre>

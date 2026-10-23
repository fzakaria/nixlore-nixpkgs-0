From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kuna: init at 1.980
Date: Fri, 23 Oct 2026 03:36:48 +0000
Message-ID: <569190.c6356770139@nixpkgs.nixlore.dev>
In-Reply-To: <569190@nixpkgs.nixlore.dev>
References: <569190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569190#issuecomment-6356770139
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 569190`
Commit: `d86eb5459def4645581b3ae815245e64e56f78bc`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- kuna

---

kuna
<pre>   Doc-tests kuna_slacomp

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

   Doc-tests kuna_sleigh

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

   Doc-tests kuna_wasm

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

error: 1 target failed:
    `-p kuna-console --test verify_symbolnamebound`</pre>

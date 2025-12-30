From: "woile" <woile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] wasm-bindgen-cli_0_2_106: init at 0.2.106
Date: Tue, 30 Dec 2025 09:18:12 +0000
Message-ID: <475122.r3617663206@nixpkgs.nixlore.dev>
In-Reply-To: <475122@nixpkgs.nixlore.dev>
References: <475122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475122#pullrequestreview-3617663206
X-GitHub-Login: woile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've tried locally on `x86_64-linux` and it build and runs:

```
nix build github:ap-1/nixpkgs/643aca4fe2987c844a8e00ca1c18e6c2f13bb76d#wasm-bindgen-cli_0_2_106
```

Reviewed-by: woile <woile@users.noreply.github.com>

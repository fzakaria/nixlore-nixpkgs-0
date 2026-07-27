From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packsquash: init at 0.4.1
Date: Mon, 27 Jul 2026 12:39:18 +0000
Message-ID: <546046.c5091393007@nixpkgs.nixlore.dev>
In-Reply-To: <546046@nixpkgs.nixlore.dev>
References: <546046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546046#issuecomment-5091393007
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/69cd9a39fc635def51e8ab438d146086b45fc2a6) · b75ebdeae3e5f8495769db9808c2cab0fba3b15f → c38383e7c606609aecdbe33288e438a1bc634eee

Expand this for a reproducible command.
```sh
npb --base b75ebdeae3e5f8495769db9808c2cab0fba3b15f --head d3126d20e82db3e427af5bee7c8963adf576fb15 --patch d3126d20e82db3e427af5bee7c8963adf576fb15...c38383e7c606609aecdbe33288e438a1bc634eee -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

➖ → ✅ · 1 package
- `packsquash`

### `aarch64-linux`

➖ → ✅ · 1 package
- `packsquash`

### `aarch64-darwin`

➖ → ✅ · 1 package
- `packsquash`

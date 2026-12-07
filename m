From: "boogiewoogit" <boogiewoogit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lasuite-docs-collaboration-server
Date: Mon, 07 Dec 2026 12:54:34 +0000
Message-ID: <589842.c7482661245@nixpkgs.nixlore.dev>
In-Reply-To: <589842@nixpkgs.nixlore.dev>
References: <589842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/589842#issuecomment-7482661245
X-GitHub-Login: boogiewoogit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`6.1.1` build fails again: https://hydra.nixos.org/build/356718509.

```
rm: cannot remove '/nix/store/s4bbiqwbrpbmdb7s1vkjdg37ha9yxs0r-lasuite-docs-collaboration-server-6.1.1/lib/node_modules/@sentry/nextjs/node_modules/@sentry/bundler-plugins/node_modules/.bin/webpack': No such file or directory
rm: cannot remove '/nix/store/s4bbiqwbrpbmdb7s1vkjdg37ha9yxs0r-lasuite-docs-collaboration-server-6.1.1/lib/node_modules/@sentry/nextjs/node_modules/@sentry/bundler-plugins/node_modules/.bin/rollup': No such file or directory
```

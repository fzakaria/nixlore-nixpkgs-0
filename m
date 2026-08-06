From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vips: 8.18.4 -> 8.18.5
Date: Thu, 06 Aug 2026 18:32:27 +0000
Message-ID: <548916.c5208228443@nixpkgs.nixlore.dev>
In-Reply-To: <548916@nixpkgs.nixlore.dev>
References: <548916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548916#issuecomment-5208228443
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 548916`
Commit: `5092c1ef08c98f83a37debf36d66a912c67cd602`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- sharkey

  :x: 2 packages failed to build:

- fastmail-desktop
- repath-studio

  :white_check_mark: 56 packages built:

- bambuddy
- bluesky-pds
- btc-rpc-explorer
- chatd
- convertx
- copyparty-full-buggy
- copyparty-most
- ctpv
- documenso
- docuseal
- ente-desktop
- factoriolab
- faircamp
- gancio
- haskellPackages.gi-vips
- imaginary
- imgproxy
- koito
- lanraragi
- lemmy-ui
- librechat
- mastodon
- musicfree-desktop
- netlify-cli
- opencloud
- papra
- photoprism
- pleroma
- previewqt
- psitransfer
- python313Packages.emmiai-noether
- python313Packages.fast-simplification
- python313Packages.gstools
- python313Packages.pykrige
- python313Packages.pyvips
- python313Packages.pyvista
- python313Packages.scooby
- python314Packages.emmiai-noether
- python314Packages.fast-simplification
- python314Packages.gstools
- python314Packages.pykrige
- python314Packages.pyvips
- python314Packages.pyvista
- python314Packages.scooby
- rocketchat-desktop
- rubyPackages.ruby-vips (rubyPackages_3_4.ruby-vips)
- rubyPackages_3_3.ruby-vips
- rubyPackages_4_0.ruby-vips
- snapweb
- sure
- ueberzugpp
- vips
- vipsdisp
- waveterm
- ytfzf
- zipline

---

repath-studio
<pre>06 08 2026 18:12:33.394:INFO [karma-server]: Karma v6.4.4 server started at http://localhost:9876/
06 08 2026 18:12:33.396:INFO [launcher]: Launching browsers ChromeHeadlessNoSandbox with concurrency unlimited
06 08 2026 18:12:33.412:INFO [launcher]: Starting browser ChromeHeadless
06 08 2026 18:12:35.403:INFO [Chrome Headless 151.0.0.0 (Linux 0.0.0)]: Connected on socket Wy7zGfDT63RW-XpwAAAB with id 93381738
LOG: &#x27;Testing a11y-test&#x27;
.
LOG: &#x27;Testing action-test&#x27;
.
LOG: &#x27;Testing app-test&#x27;
..
LOG: &#x27;Testing document-test&#x27;
......
LOG: &#x27;Testing element-impl-test&#x27;
.........
LOG: &#x27;Testing element-test&#x27;
...............06 08 2026 18:13:07.317:WARN [Chrome Headless 151.0.0.0 (Linux 0.0.0)]: Disconnected (0 times) reconnect failed before timeout of 2000ms (ping timeout)

Chrome Headless 151.0.0.0 (Linux 0.0.0) ERROR
  Disconnected reconnect failed before timeout of 2000ms (ping timeout)
Chrome Headless 151.0.0.0 (Linux 0.0.0): Executed 34 of 79 DISCONNECTED (23.616 secs / 15.363 secs)</pre>

From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.{matrix,mosaic,toffee}:_0.2.0_?= =?utf-8?q?=E2=86=92_0.3.0?=
Date: Thu, 26 Nov 2026 03:31:55 +0000
Message-ID: <590396.c7181800493@nixpkgs.nixlore.dev>
In-Reply-To: <590396@nixpkgs.nixlore.dev>
References: <590396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590396#issuecomment-7181800493
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ nix-build --no-out-link -A ocamlPackages.matrix -A ocamlPackages.mosaic -A ocamlPackages.toffee -A ocamlPackages.console -A ocamlPackages.console-eio -A nixtamal
/nix/store/fb2rxkkjvs7kbp5dsjxl4bk1h3vi390c-ocaml5.5.2-matrix-0.3.0
/nix/store/mwp5cz8xd0fhpppcypdvsrk6h7lal2vi-ocaml5.5.2-mosaic-0.3.0
/nix/store/dn8hm8dfb100v90b8d6w17a0viqqsdnk-ocaml5.5.2-toffee-0.3.0
/nix/store/rhl3ra9sxm7l67sl0djhd9bcvwizk4ah-ocaml5.5.2-console-0.10.1
/nix/store/41g1j5605fzn4rh4fw09yjwx9lc6rwhr-ocaml5.5.2-console-eio-0.10.1
/nix/store/al8ziz7s4f4q3pz4hpbygjsapfbr21jy-ocaml5.5.2-nixtamal-3.1.0-bin
```

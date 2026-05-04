From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ecdsa: 0.19.1 -> 0.19.2
Date: Mon, 04 May 2026 12:37:13 +0000
Message-ID: <516484.c4371090463@nixpkgs.nixlore.dev>
In-Reply-To: <516484@nixpkgs.nixlore.dev>
References: <516484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516484#issuecomment-4371090463
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 516484`
Commit: `240ab1bf71038ea34bee698366be233d66a6aec3`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- electron-cash
- electron-cash.dist
- opshin
- opshin.dist

  :white_check_mark: 86 packages built:

- adafruit-nrfutil
- adafruit-nrfutil.dist
- electrum-grs
- electrum-grs.dist
- electrum-ltc
- electrum-ltc.dist
- hwi (python313Packages.hwi)
- hwi.dist (python313Packages.hwi.dist)
- keepkey-agent (python313Packages.keepkey-agent)
- keepkey-agent.dist (python313Packages.keepkey-agent.dist)
- onlykey-agent
- onlykey-agent.dist
- onlykey-cli
- onlykey-cli.dist
- python313Packages.bip-utils
- python313Packages.bip-utils.dist
- python313Packages.bitbox02
- python313Packages.bitbox02.dist
- python313Packages.bitcoin-utils-fork-minimal
- python313Packages.bitcoin-utils-fork-minimal.dist
- python313Packages.block-io
- python313Packages.block-io.dist
- python313Packages.btchip-python
- python313Packages.btchip-python.dist
- python313Packages.ckcc-protocol
- python313Packages.ckcc-protocol.dist
- python313Packages.cose
- python313Packages.cose.dist
- python313Packages.cypherpunkpay
- python313Packages.cypherpunkpay.dist
- python313Packages.ecdsa
- python313Packages.ecdsa.dist
- python313Packages.keepkey
- python313Packages.keepkey.dist
- python313Packages.ledgerwallet
- python313Packages.ledgerwallet.dist
- python313Packages.libagent
- python313Packages.libagent.dist
- python313Packages.onlykey-solo-python
- python313Packages.onlykey-solo-python.dist
- python313Packages.pysatochip
- python313Packages.pysatochip.dist
- python313Packages.sendgrid
- python313Packages.sendgrid.dist
- python313Packages.tlslite-ng
- python313Packages.tlslite-ng.dist
- trezor-agent (python313Packages.trezor-agent)
- trezor-agent.dist (python313Packages.trezor-agent.dist)
- python314Packages.bip-utils
- python314Packages.bip-utils.dist
- python314Packages.bitbox02
- python314Packages.bitbox02.dist
- python314Packages.bitcoin-utils-fork-minimal
- python314Packages.bitcoin-utils-fork-minimal.dist
- python314Packages.block-io
- python314Packages.block-io.dist
- python314Packages.btchip-python
- python314Packages.btchip-python.dist
- python314Packages.ckcc-protocol
- python314Packages.ckcc-protocol.dist
- python314Packages.cose
- python314Packages.cose.dist
- python314Packages.cypherpunkpay
- python314Packages.cypherpunkpay.dist
- python314Packages.ecdsa
- python314Packages.ecdsa.dist
- python314Packages.hwi
- python314Packages.hwi.dist
- python314Packages.keepkey
- python314Packages.keepkey-agent
- python314Packages.keepkey-agent.dist
- python314Packages.keepkey.dist
- python314Packages.ledgerwallet
- python314Packages.ledgerwallet.dist
- python314Packages.libagent
- python314Packages.libagent.dist
- python314Packages.onlykey-solo-python
- python314Packages.onlykey-solo-python.dist
- python314Packages.pysatochip
- python314Packages.pysatochip.dist
- python314Packages.sendgrid
- python314Packages.sendgrid.dist
- python314Packages.tlslite-ng
- python314Packages.tlslite-ng.dist
- python314Packages.trezor-agent
- python314Packages.trezor-agent.dist

---

Error logs: `x86_64-linux`

electron-cash
<pre>global options:
  -v, --verbose         Show debugging information
  -D, --dir ELECTRON_CASH_PATH
                        electron cash directory
  -P, --portable        Use local &#x27;electron_cash_data&#x27; directory
  -w, --wallet WALLET_PATH
                        wallet path
  -wp, --walletpassword WALLET_PASSWORD
                        Supply wallet password
  --forgetconfig        Forget config on exit
  --testnet             Use Testnet
  --testnet4            Use Testnet4
  --scalenet            Use Scalenet
  --chipnet             Use Chipnet
  --regtest             Use Regtest
  -C, --console2        Use the advanced dev console for the console tab (Qt
                        only)

Run &#x27;electron-cash help &lt;command&gt;&#x27; to see the help for a command
Forbidden text detected: failed to load</pre>

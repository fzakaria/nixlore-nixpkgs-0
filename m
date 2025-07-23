From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Update many Ethereum Python packages (common fixes)
Date: Wed, 23 Jul 2025 05:30:21 +0000
Message-ID: <426863.c3105761892@nixpkgs.nixlore.dev>
In-Reply-To: <426863@nixpkgs.nixlore.dev>
References: <426863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426863#issuecomment-3105761892
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 426863`
Commit: `bc6b40a52e8be3a2a685c35296ad178c0cf77dc3`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- python312Packages.py-eth-sig-utils
- python312Packages.py-eth-sig-utils.dist
- python313Packages.py-eth-sig-utils
- python313Packages.py-eth-sig-utils.dist

  :x: 21 packages failed to build:

- echidna
- python312Packages.eth-account
- python312Packages.eth-account.dist
- python312Packages.eth-keyfile
- python312Packages.eth-keyfile.dist
- python312Packages.eth-tester
- python312Packages.eth-tester.dist
- python312Packages.slither-analyzer
- python312Packages.slither-analyzer.dist
- python312Packages.web3
- python312Packages.web3.dist
- python313Packages.eth-account
- python313Packages.eth-account.dist
- python313Packages.eth-keyfile
- python313Packages.eth-keyfile.dist
- python313Packages.eth-tester
- python313Packages.eth-tester.dist
- slither-analyzer (python313Packages.slither-analyzer)
- slither-analyzer.dist (python313Packages.slither-analyzer.dist)
- python313Packages.web3
- python313Packages.web3.dist

  :white_check_mark: 40 packages built:

- python312Packages.eth-abi
- python312Packages.eth-abi.dist
- python312Packages.eth-keys
- python312Packages.eth-keys.dist
- python312Packages.eth-rlp
- python312Packages.eth-rlp.dist
- python312Packages.eth-typing
- python312Packages.eth-typing.dist
- python312Packages.eth-utils
- python312Packages.eth-utils.dist
- python312Packages.hexbytes
- python312Packages.hexbytes.dist
- python312Packages.py-ecc
- python312Packages.py-ecc.dist
- python312Packages.py-evm
- python312Packages.py-evm.dist
- python312Packages.rlp
- python312Packages.rlp.dist
- python312Packages.trie
- python312Packages.trie.dist
- python313Packages.eth-abi
- python313Packages.eth-abi.dist
- python313Packages.eth-keys
- python313Packages.eth-keys.dist
- python313Packages.eth-rlp
- python313Packages.eth-rlp.dist
- python313Packages.eth-typing
- python313Packages.eth-typing.dist
- python313Packages.eth-utils
- python313Packages.eth-utils.dist
- python313Packages.hexbytes
- python313Packages.hexbytes.dist
- python313Packages.py-ecc
- python313Packages.py-ecc.dist
- python313Packages.py-evm
- python313Packages.py-evm.dist
- python313Packages.rlp
- python313Packages.rlp.dist
- python313Packages.trie
- python313Packages.trie.dist

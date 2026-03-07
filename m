From: "Vinetos" <Vinetos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-openstackclient: enable bash completion
Date: Sat, 07 Mar 2026 20:48:58 +0000
Message-ID: <497687.c4017319304@nixpkgs.nixlore.dev>
In-Reply-To: <497687@nixpkgs.nixlore.dev>
References: <497687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497687#issuecomment-4017319304
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 497687`
Commit: `cb8f9bcd3c2ae74147a33f36a12d73cc7cfd9fd5`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.python-troveclient
- python314Packages.python-troveclient.dist

  :white_check_mark: 21 packages built:

- heatclient (python313Packages.python-heatclient)
- heatclient.dist (python313Packages.python-heatclient.dist)
- magnumclient (python313Packages.python-magnumclient)
- magnumclient.dist (python313Packages.python-magnumclient.dist)
- neutronclient (python313Packages.python-neutronclient)
- neutronclient.dist (python313Packages.python-neutronclient.dist)
- nixpkgs-manual
- openstackclient (python313Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python313Packages.python-openstackclient.dist)
- troveclient (python313Packages.python-troveclient)
- troveclient.dist (python313Packages.python-troveclient.dist)
- python314Packages.python-heatclient
- python314Packages.python-heatclient.dist
- python314Packages.python-magnumclient
- python314Packages.python-magnumclient.dist
- python314Packages.python-neutronclient
- python314Packages.python-neutronclient.dist
- python314Packages.python-openstackclient
- python314Packages.python-openstackclient.dist

---

Error logs: `x86_64-linux`

python314Packages.python-troveclient
<pre> - Worker 4 (17 tests) =&gt; 0:00:00.347002
 - Worker 5 (17 tests) =&gt; 0:00:00.305288
 - Worker 6 (17 tests) =&gt; 0:00:00.291697
 - Worker 7 (17 tests) =&gt; 0:00:00.317641
 - Worker 8 (17 tests) =&gt; 0:00:00.279970
 - Worker 9 (17 tests) =&gt; 0:00:00.323188
 - Worker 10 (17 tests) =&gt; 0:00:00.292411
 - Worker 11 (17 tests) =&gt; 0:00:00.272293
 - Worker 12 (17 tests) =&gt; 0:00:00.289189
 - Worker 13 (17 tests) =&gt; 0:00:00.297320
 - Worker 14 (16 tests) =&gt; 0:00:00.233841
 - Worker 15 (16 tests) =&gt; 0:00:00.238245
 - Worker 16 (16 tests) =&gt; 0:00:00.261083
 - Worker 17 (16 tests) =&gt; 0:00:00.242989
 - Worker 18 (16 tests) =&gt; 0:00:00.303185
 - Worker 19 (16 tests) =&gt; 0:00:00.255102
 - Worker 20 (16 tests) =&gt; 0:00:00.147397
 - Worker 21 (16 tests) =&gt; 0:00:00.247675
 - Worker 22 (16 tests) =&gt; 0:00:00.233460
 - Worker 23 (16 tests) =&gt; 0:00:00.279507</pre>

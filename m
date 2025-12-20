From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nexusrpc: 1.2.0 -> 1.3.0
Date: Sat, 20 Dec 2025 17:57:52 +0000
Message-ID: <469852.r3601209027@nixpkgs.nixlore.dev>
In-Reply-To: <469852@nixpkgs.nixlore.dev>
References: <469852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469852#pullrequestreview-3601209027
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Good to go now that the new `temporalio` is out:

```
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for temporalio-1.21.1-cp310-abi3-linux_x86_64.whl
  - nexus-rpc==1.3.0 not satisfied by version 1.2.0
```

Reviewed-by: jpds <jpds@users.noreply.github.com>

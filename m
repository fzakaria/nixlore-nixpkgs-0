From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] maintainers/scripts: add coverage script
Date: Wed, 10 Jun 2026 01:02:28 +0000
Message-ID: <530162.c4665509498@nixpkgs.nixlore.dev>
In-Reply-To: <530162@nixpkgs.nixlore.dev>
References: <530162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530162#issuecomment-4665509498
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a small snippet of what the output looks like for me:
```json
[
...
  {
    "__structuredAttrs": false,
    "name": "vscode-extension-teamtype-teamtype-0.8.2",
    "pname": "vscode-extension-teamtype-teamtype",
    "strictDeps": false,
    "version": "0.8.2"
  },
  {
    "__structuredAttrs": false,
    "name": "wasm-language-tools-0.10.7",
    "pname": "wasm-language-tools",
    "strictDeps": true,
    "version": "0.10.7"
  },
  {
    "__structuredAttrs": false,
    "name": "wavelog-2.5",
    "pname": "wavelog",
    "strictDeps": false,
    "version": "2.5"
  },
  {
    "__structuredAttrs": false,
    "name": "zvm-0.8.22",
    "pname": "zvm",
    "strictDeps": true,
    "version": "0.8.22"
  }
]
```

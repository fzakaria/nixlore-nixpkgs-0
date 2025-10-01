From: "isomoes" <isomoes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.104.1 -> 1.104.2
Date: Wed, 01 Oct 2025 11:03:18 +0000
Message-ID: <447688.c3355809867@nixpkgs.nixlore.dev>
In-Reply-To: <447688@nixpkgs.nixlore.dev>
References: <447688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447688#issuecomment-3355809867
X-GitHub-Login: isomoes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build/Darwin: shell error log at https://github.com/NixOS/nixpkgs/actions/runs/18157795084/job/51681587402  - _Internal server error_ ? We created this diff by running `./pkgs/applications/editors/vscode/update-vscode.sh`

```
The job was not acquired by Runner of type hosted even after multiple attempts
Internal server error. Correlation ID: 714ec198-9758-4a32-846f-6d1ddb971ffd
```

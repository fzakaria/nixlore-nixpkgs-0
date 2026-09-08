From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] truecrack: modernize and remove cudatoolkit
Date: Tue, 08 Sep 2026 20:38:55 +0000
Message-ID: <561405.c5591552093@nixpkgs.nixlore.dev>
In-Reply-To: <561405@nixpkgs.nixlore.dev>
References: <561405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561405#issuecomment-5591552093
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 561405 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --additional-package truecrack.gpuCheck`
Commit: `f6c57beaa767e2344a23c03f40528d5c834b6b2e`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- truecrack (truecrack-cuda)
- truecrack.gpuCheck

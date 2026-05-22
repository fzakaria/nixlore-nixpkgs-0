From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aider-chat: add missing rsa dependency to fix build
Date: Fri, 22 May 2026 08:40:44 +0000
Message-ID: <522747.c4517076026@nixpkgs.nixlore.dev>
In-Reply-To: <522747@nixpkgs.nixlore.dev>
References: <522747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522747#issuecomment-4517076026
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 522747`
Commit: [`d02c939bfc2b22f64b778532f0dc4c98f03c2241`](https://github.com/NixOS/nixpkgs/commit/d02c939bfc2b22f64b778532f0dc4c98f03c2241) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d02c939bfc2b22f64b778532f0dc4c98f03c2241..pull/522747/head))
Merge: [`6d62dc0a5b8c7722482fbeaaecf1da11a96c99f7`](https://github.com/NixOS/nixpkgs/commit/6d62dc0a5b8c7722482fbeaaecf1da11a96c99f7)

Logs: https://github.com/drupol/nixpkgs-review-gha/actions/runs/26276671279

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- aider-chat
- aider-chat-full
- aider-chat-with-bedrock
- aider-chat-with-browser
- aider-chat-with-help
- aider-chat-with-playwright

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- aider-chat-full
- aider-chat-with-help

  :white_check_mark: 4 packages built:

- aider-chat
- aider-chat-with-bedrock
- aider-chat-with-browser
- aider-chat-with-playwright

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- aider-chat
- aider-chat-with-bedrock
- aider-chat-with-browser
- aider-chat-with-playwright

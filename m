From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aider-chat: add missing rsa dependency to fix build
Date: Fri, 22 May 2026 02:26:35 +0000
Message-ID: <522747.c4514445194@nixpkgs.nixlore.dev>
In-Reply-To: <522747@nixpkgs.nixlore.dev>
References: <522747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522747#issuecomment-4514445194
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 522747`
Commit: [`d02c939bfc2b22f64b778532f0dc4c98f03c2241`](https://github.com/NixOS/nixpkgs/commit/d02c939bfc2b22f64b778532f0dc4c98f03c2241) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d02c939bfc2b22f64b778532f0dc4c98f03c2241..pull/522747/head))
Merge: [`ae8f02b5174abc010348735ebf03f8b6a05281f1`](https://github.com/NixOS/nixpkgs/commit/ae8f02b5174abc010348735ebf03f8b6a05281f1)

Logs: https://github.com/yzx9/nixpkgs-review-gha/actions/runs/26264425234

---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- aider-chat
- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-bedrock
- aider-chat-with-bedrock.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- aider-chat-with-playwright
- aider-chat-with-playwright.dist
- aider-chat.dist

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist

  :white_check_mark: 8 packages built:

- aider-chat
- aider-chat-with-bedrock
- aider-chat-with-bedrock.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- aider-chat-with-playwright
- aider-chat-with-playwright.dist
- aider-chat.dist

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 8 packages built:

- aider-chat
- aider-chat-with-bedrock
- aider-chat-with-bedrock.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- aider-chat-with-playwright
- aider-chat-with-playwright.dist
- aider-chat.dist

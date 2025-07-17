From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aider-chat: 0.85.1 -> 0.85.2, fix tree-sitter query
Date: Thu, 17 Jul 2025 05:38:33 +0000
Message-ID: <425990.c3082613498@nixpkgs.nixlore.dev>
In-Reply-To: <425990@nixpkgs.nixlore.dev>
References: <425990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425990#issuecomment-3082613498
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/425767 this is needed to fix the aider-chat-full/playwright builds.

also. py-tree-sitter is updated in this PR https://github.com/NixOS/nixpkgs/pull/425777 would that fix the upstream dependency that you are patching?

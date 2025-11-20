From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang-tools: clangd broken after staging-next 2025-11-02 merge
Date: Thu, 20 Nov 2025 06:54:38 +0000
Message-ID: <463367.c3556216232@nixpkgs.nixlore.dev>
In-Reply-To: <463367@nixpkgs.nixlore.dev>
References: <463367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463367#issuecomment-3556216232
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fixed by #462747, which was already cherrypicked into staging-25.11, so this issue may already be solved and just needs to make its way through staging and into channels.

It's really unfortunate that I only ever figure out that someone else has beat me to the punch with a fix after doing all of the work that would have been needed in the first place. Oh well, it is what it is...

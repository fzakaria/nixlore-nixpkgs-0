From: "TheDSCPL" <TheDSCPL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] claude-code: 2.1.17 -> 2.1.19
Date: Mon, 26 Jan 2026 15:23:57 +0000
Message-ID: <483708.c3800166407@nixpkgs.nixlore.dev>
In-Reply-To: <483708@nixpkgs.nixlore.dev>
References: <483708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483708#issuecomment-3800166407
X-GitHub-Login: TheDSCPL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if this is a known issue or not, but npm is no longer the correct way to install Claude according to this warning:

> Claude Code has switched from npm to native installer. Run `claude install` or see https://docs.anthropic.com/en/docs/claude-code/getting-started for more options.

Screenshot;
https://github.com/user-attachments/assets/95a664fa-57f7-4fce-85e8-f298deaa37f8

The screenshot is from this branch.

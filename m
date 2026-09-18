From: "enzuru" <enzuru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome-mahjongg: 49.1.1 -> 51.0
Date: Fri, 18 Sep 2026 16:15:34 +0000
Message-ID: <564416.c5732830331@nixpkgs.nixlore.dev>
In-Reply-To: <564416@nixpkgs.nixlore.dev>
References: <564416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564416#issuecomment-5732830331
X-GitHub-Login: enzuru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thunze I apologize, I misremembered this part from my last reading:

> In the case of LLM‐based AI tooling used for commits, this must be in the form of an Assisted-by: Git commit trailer, including at least the tool name and the primary model name and version used for the contribution. A Co-authored-by: trailer does not satisfy this policy.

I believe I have rectified the issue now with:

> Assisted-by: Claude Code (model: Claude Opus 5, claude-opus-5)

I would like to confirm again that I've tested building and using the application locally.

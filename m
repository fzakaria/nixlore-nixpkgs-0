From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] python3Packages.{langchain,langgraph}*: bump to 1.0.x; bump anthropic, google-ai-generative-language, instructor, jiter, openai, and openai-agents
Date: Fri, 24 Oct 2025 21:17:52 +0000
Message-ID: <455030.c3444940513@nixpkgs.nixlore.dev>
In-Reply-To: <455030@nixpkgs.nixlore.dev>
References: <455030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455030#issuecomment-3444940513
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like this needs to target staging?

I want to get the kinks worked out on master before retargeting to staging. Most of the build issues are from sbcl/kaleido.

From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: playwright-driver.browsers: Chromium and WebKit are broken
Date: Mon, 06 Apr 2026 05:44:41 +0000
Message-ID: <507112.c4190547742@nixpkgs.nixlore.dev>
In-Reply-To: <507112@nixpkgs.nixlore.dev>
References: <507112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507112#issuecomment-4190547742
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@UlyssesZh sorry for the wrong command, it looks like it's not possible to pass browsers args through command. Anyway the problem is machine specific, it's impossible for me to debug it. If you have access to some LLM agent you can try ask it to debug it inside nixpkgs repo, they are quite good at testing different options quickly when they have a failing feedback loop.

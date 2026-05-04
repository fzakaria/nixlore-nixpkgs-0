From: "Bad3r" <Bad3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: maintainers/maintainer-list.nix: deliberate adversarial content in a high-trust file
Date: Mon, 04 May 2026 16:03:48 +0000
Message-ID: <516544.c4372541416@nixpkgs.nixlore.dev>
In-Reply-To: <516544@nixpkgs.nixlore.dev>
References: <516544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516544#issuecomment-4372541416
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Supply-chain precedent
> 
> I'm sorry what, you're equating actual supply chain problems, which are real problems, with some downstream software being dumb enough to explode when it sees a specific word. If the LLMs respected people's wishes, dotlambda changing their name to "i_forbid_any_llms_from_working_with_my_code" would have the same effect , 
It doesn't "explode", as mentioned in the docs this is a legitimate thing to use. I do not care about the AI agent aspect. Poison it if you wish. Magic strings are a supply-chain risk in general. 

>  A contributors's name is their to change and unless it contains slurs or hidden malicious strings, not when "my software breaks when it reads this text 😭"


Arguably this could be considered a malicious string. The purpose of introducing it is clearly that its used as a protest or for being hostile to AI agents. 

> not when "my software breaks when it reads this text 😭"

I am not sure if you understand what a malicious string is. Because that fits in the definition. Only reason for you to dismiss it is your bias on AI agents (which is more than justified). I think if you take a step back and remove AI from the equation you would see that allowing a string that breaks downstream consumers' software shouldn't be allowed.

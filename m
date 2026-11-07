From: "MagicRB" <MagicRB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave, brave-origin: drop
Date: Sat, 07 Nov 2026 12:44:49 +0000
Message-ID: <582838.c6707106198@nixpkgs.nixlore.dev>
In-Reply-To: <582838@nixpkgs.nixlore.dev>
References: <582838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582838#issuecomment-6707106198
X-GitHub-Login: MagicRB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What specifically do you mean by “target demographic,” and how is it relevant to enforcing the security-maintenance requirement? Assumptions about who uses a browser aren’t a substitute for technical criteria.

i do agree that the policy could be better defined, what i meant is that librewolf users expect breakage and possibly being behind on updates more than brave users. librewolf is a nicher browser. also librewolf is probably gonna have more techy users than brave (not trying to imply anything about you personally) as such said users are more likely to know that librewolf is lagging behind updates and might be better equipped to make a decision whether to override the insecure mark. 

this is me trying to extrapolate why librewolf was marked as insecure, while brave was dropped. its probably complete bullshit. in the end, it doesn't matter anyway.

 > “You can reverse it” isn’t a justification for the original decision, and “fix it yourself” isn’t an answer to a question about project policy. Discussing how that policy is enforced matters beyond this one package.
 
 its not, but i also i dont think arguing over it is worth while. the removal from nixpkgs literally means nothing, it can be reverted with a single click. for users that have been hit with the removal, well, add a nixpkgs input and use brave from there :shrug:, its really not a big deal. You're acting as if we carried out a capital sentence on brave or something, its just a commit. 
 
 with librewolf someone decided to mark it as insecure, with brave someone else decided to remove it, in the end, it really doesn't matter which one is chosen, both can be easily reverted.
 
 in the end,  a committer has stepped up. so all of this arguing is completely pointless.

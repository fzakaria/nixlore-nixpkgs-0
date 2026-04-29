From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: establish initial automation/AI/LLM policy
Date: Wed, 29 Apr 2026 11:17:12 +0000
Message-ID: <514587.c4343186398@nixpkgs.nixlore.dev>
In-Reply-To: <514587@nixpkgs.nixlore.dev>
References: <514587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514587#issuecomment-4343186398
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> includes code comments into the notion of code, then there too one can have LLM-generated code due to accessibility tools.

welp, there's a difference:
- if they voice-dictated their writing, preferably to a specialized LLM (if LLM), it's not generation (as long as the misinterpretations aren't too common/severe), the person knows and controls what they write/say
- if they said "write me a package recipe" and got the recipe that way, it's generated 

the former should go into its own category, like "LLM-assisted (accessibility)", the latter — into "LLM-generated"

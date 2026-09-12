From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustfs: reduce test compilation resource usage
Date: Sat, 12 Sep 2026 16:07:35 +0000
Message-ID: <560081.c5647046633@nixpkgs.nixlore.dev>
In-Reply-To: <560081@nixpkgs.nixlore.dev>
References: <560081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560081#issuecomment-5647046633
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I follow this correctly, debug mode was significantly faster than disabling LTO and setting codegen units?

Also are you using LLM assistance? If so, you should explicitly call that out.

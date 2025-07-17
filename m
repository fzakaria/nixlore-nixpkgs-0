From: "Verity-Freedom" <Verity-Freedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Portable dependencies?
Date: Thu, 17 Jul 2025 11:53:42 +0000
Message-ID: <425977.c3083768640@nixpkgs.nixlore.dev>
In-Reply-To: <425977@nixpkgs.nixlore.dev>
References: <425977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425977#issuecomment-3083768640
X-GitHub-Login: Verity-Freedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Link statically, that's the only way to be "portable".

Would be much better if on attempt to .sh using LD_LIBRARY it tried to search for dependencies and then said what and if dependencies are missing. You just don't want to use the function because users of nix os must suffer, even if someone genuinely tried, even if it's a literal chatgpt method for fixing things on other distributions. There are no words in language to describe the hate that I feel to such attitude to normal users, it's the direct opposite of all KISS-principles.

From: "paepckehh" <paepckehh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/blocky: allow socket db connection
Date: Sat, 21 Feb 2026 20:51:15 +0000
Message-ID: <492411.c3939462220@nixpkgs.nixlore.dev>
In-Reply-To: <492411@nixpkgs.nixlore.dev>
References: <492411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492411#issuecomment-3939462220
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... sorry meant **adding**, the cumulative result should read as: 


[ "AF_INET" "AF_INET6" "AF_UNIX" ];


I understand and appreciate your very specific approach. If you are more comfortable with more  detailed restrictions, ok for me. 


No LLM here. 
Just lazy human.

Proof: LLM would never try to  use KISS principle to keep LOC count low for improved future maintainability. Your LLM Companion will always add tons of unnecessary, hard to maintain code and future pain.

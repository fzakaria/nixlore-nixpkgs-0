From: "plarpoon" <plarpoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [26.05] tutanota-desktop: 348.260506.0 -> 371.261123.0
Date: Sun, 29 Nov 2026 05:58:04 +0000
Message-ID: <594894.c7251565562@nixpkgs.nixlore.dev>
In-Reply-To: <594894@nixpkgs.nixlore.dev>
References: <594894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594894#issuecomment-7251565562
X-GitHub-Login: plarpoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mdaniels5757 I am apologizing for pinging you, I did this just because you handled this other backport #594703 so you are already aware of what is going on.
  
I took the idea from @iedame 
https://github.com/NixOS/nixpkgs/pull/594095#issuecomment-7220593385
  
The bot flags "changes requested" but that is just because 26.05 has an older design than master. I kept the layout from 26.05 that keeps out darwinSrc and update.sh on purpose. That message can likely be safely dismissed.

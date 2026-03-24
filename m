From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Tue, 24 Mar 2026 19:28:24 +0000
Message-ID: <446307.c4120829554@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4120829554
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevertheless, I think, the best conclusion would be, to really just let `crowdsec-setup` execute a script and literally use `mkdir`, etc. to create every file and directory like crowdsec does... in the end...

Does everyone agree here? If no complains are coming until tomorrow, I'll give it a try (hopefully the last try). >:(

Let me mark this as a draft until then....

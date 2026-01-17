From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore-evolution: init at 3.7.0
Date: Sat, 17 Jan 2026 03:10:02 +0000
Message-ID: <478650.c3762567409@nixpkgs.nixlore.dev>
In-Reply-To: <478650@nixpkgs.nixlore.dev>
References: <478650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478650#issuecomment-3762567409
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This package would need to be updated often. Could we add an update script to do it automatically?
> 
> Yeah that sounds like a good idea. I'm not exactly sure how to do that though. Are there any resources or specific techniques I can learn to do that?

Some packages in nixpkgs defined them. passthru.updateScript

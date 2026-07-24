From: "JasperSurmont" <JasperSurmont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bolt-launcher: Unable to find `libgdk-x11-2.0.so.0` followed by `stack smashing detected` when launching RS3
Date: Fri, 24 Jul 2026 11:12:20 +0000
Message-ID: <545199.c5069220377@nixpkgs.nixlore.dev>
In-Reply-To: <545199@nixpkgs.nixlore.dev>
References: <545199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545199#issuecomment-5069220377
X-GitHub-Login: JasperSurmont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, 
Are you sure you installed bolt-launcher with enableRS3 override set to true?

Only then the necessary packages are installed for RS3

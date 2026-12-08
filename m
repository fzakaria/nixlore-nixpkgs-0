From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm_1_11: mark EOL
Date: Tue, 08 Dec 2026 09:15:49 +0000
Message-ID: <597761.c7512073899@nixpkgs.nixlore.dev>
In-Reply-To: <597761@nixpkgs.nixlore.dev>
References: <597761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597761#issuecomment-7512073899
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jopejoe1 i know you've raised opposition to adding these to permittedInsecurePackages. I'm still opening this to at least document the procedural change and because i do thing there is an (slight) argument to be made to do it this way.

As this is needed in the upgrade procedure and has a requirement on a `big-parallel` builder I'm fine with giving this an exception.

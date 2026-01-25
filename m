From: "SMFloris" <SMFloris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/virtualisation: nixos-container improve imperative container options
Date: Sun, 25 Jan 2026 10:48:39 +0000
Message-ID: <478888.c3796426996@nixpkgs.nixlore.dev>
In-Reply-To: <478888@nixpkgs.nixlore.dev>
References: <478888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478888#issuecomment-3796426996
X-GitHub-Login: SMFloris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the case for imperative containers is just to one-off test things quickly. After that, in prod, is easy to upgrade to a more sturdy declarative config.

Since the tool is already in nixpkgs and I am also using it one-off for agentic coding and such on my machine - I thought why not give it some missing features?

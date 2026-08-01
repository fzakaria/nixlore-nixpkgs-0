From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.paho-mqtt: regenerate certificates for tests
Date: Sat, 01 Aug 2026 05:06:54 +0000
Message-ID: <541855.c5149916860@nixpkgs.nixlore.dev>
In-Reply-To: <541855@nixpkgs.nixlore.dev>
References: <541855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541855#issuecomment-5149916860
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I dislike about this is that I need to somehow filter home-assistant packages from assessments of staging* state.  It's just flipping on and off randomly.  And thousands of regressing builds is an issue which we try to resolve _normally_.

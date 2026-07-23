From: "nemeott" <nemeott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore-evolution: fix darwin build
Date: Thu, 23 Jul 2026 16:17:28 +0000
Message-ID: <538827.c5060757466@nixpkgs.nixlore.dev>
In-Reply-To: <538827@nixpkgs.nixlore.dev>
References: <538827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538827#issuecomment-5060757466
X-GitHub-Login: nemeott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just tried updating my nixpkgs and building MuseScore Evolution but got some errors. Look like Hydra gets the same errors (https://hydra.nixos.org/build/336768166) too. Looks related to #540499, which was resolved by #540304. I figure we can just apply the same changes.
> 
> Going to create a new PR for this.

Looks like you might have to merge the changes after all... The PR I created for this is merged into master.

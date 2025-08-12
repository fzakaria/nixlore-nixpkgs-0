From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Move all stdenv lookups out of mkDerivation
Date: Tue, 12 Aug 2025 17:20:36 +0000
Message-ID: <431756.r3111457612@nixpkgs.nixlore.dev>
In-Reply-To: <431756@nixpkgs.nixlore.dev>
References: <431756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431756#pullrequestreview-3111457612
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Requesting changes **only** for the `defaultConfigurePlatformsFlags` searching and the `system` hoisting. Everything else is me puzzling over how this whole thing came to be.

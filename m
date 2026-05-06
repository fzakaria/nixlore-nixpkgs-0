From: "skowalak" <skowalak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paisa: nodejs_20 EOL -> nodejs_22
Date: Wed, 06 May 2026 10:52:32 +0000
Message-ID: <517265.c4387271821@nixpkgs.nixlore.dev>
In-Reply-To: <517265@nixpkgs.nixlore.dev>
References: <517265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517265#issuecomment-4387271821
X-GitHub-Login: skowalak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still does not build due to known problems with NodeJS 22 and canvas (i.e. node-gyp).

From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] owmods-{cli, gui}: Use system aws-lc
Date: Sun, 08 Nov 2026 19:54:17 +0000
Message-ID: <585063.r5819417404@nixpkgs.nixlore.dev>
In-Reply-To: <585063@nixpkgs.nixlore.dev>
References: <585063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585063#pullrequestreview-5819417404
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

other than this one small change, all looks good to me. binaries appear to link the system libraries correctly, and seem to run fine (though i don't use them so can't test extensively).

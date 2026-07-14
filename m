From: "xoconoch" <xoconoch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildOpenSCADPackage: init
Date: Tue, 14 Jul 2026 13:17:52 +0000
Message-ID: <536489.c4969586138@nixpkgs.nixlore.dev>
In-Reply-To: <536489@nixpkgs.nixlore.dev>
References: <536489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536489#issuecomment-4969586138
X-GitHub-Login: xoconoch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bash glob implementation failed with filenames containing spaces, so I modified the loop a little bit

From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blender: (Enhancement) add oneAPI support
Date: Fri, 03 Jul 2026 19:26:54 +0000
Message-ID: <447245.c4878908642@nixpkgs.nixlore.dev>
In-Reply-To: <447245@nixpkgs.nixlore.dev>
References: <447245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447245#issuecomment-4878908642
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you sure that this is blocked by #367722? blender says it needs intel-compute-runtime and oneAPI Level-Zero Loader which both seem to be present in nixpkgs: `intel-compute-runtime` and `level-zero`.

I also have the required hardware which I could test on.

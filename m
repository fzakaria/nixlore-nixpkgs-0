From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gst_all_1.gstreamermm: modernize
Date: Sat, 21 Nov 2026 21:35:25 +0000
Message-ID: <588851.c7069580511@nixpkgs.nixlore.dev>
In-Reply-To: <588851@nixpkgs.nixlore.dev>
References: <588851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588851#issuecomment-7069580511
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!
As a side note, we should really try get rid of gstreamermm as it's an old mess and there's only one remaining user in tree. Hopefully subtitleeditor will be updated to get rid of the dependency at some point.

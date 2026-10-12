From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gstreamer: 1.28.7 -> 1.28.8
Date: Mon, 12 Oct 2026 22:31:00 +0000
Message-ID: <571944.c6133848098@nixpkgs.nixlore.dev>
In-Reply-To: <571944@nixpkgs.nixlore.dev>
References: <571944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571944#issuecomment-6133848098
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following build fine in my testing: `gst_all_1.gstreamer{,.tests} gst_all_1.gst-plugins-{base,good,bad,ugly}{,.tests} gst_all_1.gst-{devtools,editing-services,rtsp-server,libav}`

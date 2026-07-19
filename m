From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst-plugins-rs: 0.14.4 -> 0.15.3
Date: Sun, 19 Jul 2026 22:20:59 +0000
Message-ID: <534714.c5017590713@nixpkgs.nixlore.dev>
In-Reply-To: <534714@nixpkgs.nixlore.dev>
References: <534714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534714#issuecomment-5017590713
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for also looking into the test failures, will incorporate the changes ASAP. And sorry for the mislabeled webrtc/isobmff tests, it sounds quite plausible that I mixed up some test failures there (already spent a while debugging other build issues at that point).

We should probably upstream the doctest fixes. I'm a bit surprised nobody else noticed them previously tbh.

From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openvino-genai: init at 2026.2.0.0
Date: Wed, 27 May 2026 21:39:50 +0000
Message-ID: <524922.rc3313996193@nixpkgs.nixlore.dev>
In-Reply-To: <524922.rc3312483257@nixpkgs.nixlore.dev>
References: <524922@nixpkgs.nixlore.dev> <524922.rc3312483257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524922#discussion_r3313996193
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvino-genai/move-gguf-format-template-into-header.patch b/pkgs/by-name/op/openvino-genai/move-gguf-format-template-into-header.patch

I'll look into it later as it's a C++ change on a pure-C library. Probably easier to just submit it into openvino's vendored thing.

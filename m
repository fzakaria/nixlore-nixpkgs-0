From: "robbevp" <robbevp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gem-config: ruby-vips 2.3.0 support
Date: Tue, 06 Jan 2026 07:37:38 +0000
Message-ID: <472158.c3713524894@nixpkgs.nixlore.dev>
In-Reply-To: <472158@nixpkgs.nixlore.dev>
References: <472158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472158#issuecomment-3713524894
X-GitHub-Login: robbevp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be compatible with 2.2.5. In that version, the string `FFI.library_name` is not present so the previous replacements will still be used

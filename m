From: "MaxWipfli" <MaxWipfli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: patchelf failures caused by 0.19.2
Date: Tue, 27 Oct 2026 15:33:05 +0000
Message-ID: <577387.c6446207513@nixpkgs.nixlore.dev>
In-Reply-To: <577387@nixpkgs.nixlore.dev>
References: <577387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577387#issuecomment-6446207513
X-GitHub-Login: MaxWipfli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#576779 is also (partially) caused by this, and the accompanying PR #578975 will contain a fix that can be reverted for the new `patchelf` version.

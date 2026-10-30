From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepfilternet: use forced system jemalloc
Date: Fri, 30 Oct 2026 14:19:14 +0000
Message-ID: <580691.c6525035054@nixpkgs.nixlore.dev>
In-Reply-To: <580691@nixpkgs.nixlore.dev>
References: <580691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580691#issuecomment-6525035054
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure. It's set here https://github.com/Rikorose/DeepFilterNet/blob/d375b2d8309e0935d165700c91da9de862a99c31/libDF/src/bin/enhance_wav.rs#L17-L18
and the feature enabled here
https://github.com/Rikorose/DeepFilterNet/blob/d375b2d8309e0935d165700c91da9de862a99c31/ladspa/Cargo.toml#L19

From: "luytan" <luytan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asusctl: add driver runpath to rog-control-center
Date: Wed, 11 Nov 2026 18:36:34 +0000
Message-ID: <586781.c6804176258@nixpkgs.nixlore.dev>
In-Reply-To: <586781@nixpkgs.nixlore.dev>
References: <586781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586781#issuecomment-6804176258
X-GitHub-Login: luytan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We use NVML as a fallback because nvidia drivers does not exposes any hwmon node.

I do not own a nvidia laptop, i cannot test this one

From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 8.1.0 -> 8.2.0
Date: Thu, 12 Mar 2026 08:51:04 +0000
Message-ID: <499052.c4045015885@nixpkgs.nixlore.dev>
In-Reply-To: <499052@nixpkgs.nixlore.dev>
References: <499052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499052#issuecomment-4045015885
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Providing `boringssl` as an input doesn't seem to be necessary anymore. Please correct me if I'm wrong.

We will be using the vendored version then. I think it's preferable to use the one from nixpkgs.

From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LibreSSL ocspcheck through 4.4.0 Cleartext Transmission of OCSP Requests via url2host()
Date: Mon, 23 Nov 2026 15:51:58 +0000
Message-ID: <580855.c7106232416@nixpkgs.nixlore.dev>
In-Reply-To: <580855@nixpkgs.nixlore.dev>
References: <580855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580855#issuecomment-7106232416
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I submitted [#590505](https://github.com/NixOS/nixpkgs/pull/590505) to update to 4.4.1. I find this report here very hard to parse, too much noise and too little useful information. (I need to know, which versions are vulnerable, and in which version was it fixed?) But I assume it is fixed in 4.4.1?

Fixed in v4.4.1, everything prior to that (including all current v4.3 releases) are vulnerable.

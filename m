From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Asterisk xml.c uses unsafe XML_PARSE_NOENT leading to potential XXE Injection
Date: Tue, 10 Feb 2026 14:28:19 +0000
Message-ID: <488043.c3877981806@nixpkgs.nixlore.dev>
In-Reply-To: <488043@nixpkgs.nixlore.dev>
References: <488043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488043#issuecomment-3877981806
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what i can tell this should be resolved with both #488821 and #488821 beeing merged.

From: "backspace-phill" <backspace-phill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcrl2: fixed darwin build
Date: Thu, 02 Apr 2026 12:07:44 +0000
Message-ID: <499239.c4177301098@nixpkgs.nixlore.dev>
In-Reply-To: <499239@nixpkgs.nixlore.dev>
References: <499239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499239#issuecomment-4177301098
X-GitHub-Login: backspace-phill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found out I forgot to add a Wrapper to run the executable from the terminal on macOS

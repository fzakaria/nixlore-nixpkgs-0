From: "camelpunch" <camelpunch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwig-studio: fixes the onset detection when started from the desktop
Date: Wed, 21 Jan 2026 16:20:34 +0000
Message-ID: <482022.c3779336439@nixpkgs.nixlore.dev>
In-Reply-To: <482022@nixpkgs.nixlore.dev>
References: <482022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482022#issuecomment-3779336439
X-GitHub-Login: camelpunch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I'm spreading lies again. Onset detection of newly-imported files does work. The test for this is tricky as you have to remember that onsets get detected on import (I think?).

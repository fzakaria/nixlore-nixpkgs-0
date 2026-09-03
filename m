From: "mhutter" <mhutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Please update the Omnissa Horizon Client to version 2026-08-24
Date: Thu, 03 Sep 2026 14:59:50 +0000
Message-ID: <551571.c5527681128@nixpkgs.nixlore.dev>
In-Reply-To: <551571@nixpkgs.nixlore.dev>
References: <551571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551571#issuecomment-5527681128
X-GitHub-Login: mhutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While updating the package I also discovered that the current package has a mismatch between the version that's in the metadata (2605), and the actually downloaded tarball (2603). But IIRC we just copied that verbatim from the product download page.

From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/homebox: set TMPDIR to fix uploading attachments/images
Date: Sun, 11 Jan 2026 14:47:43 +0000
Message-ID: <479022.c3734668800@nixpkgs.nixlore.dev>
In-Reply-To: <479022@nixpkgs.nixlore.dev>
References: <479022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479022#issuecomment-3734668800
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out there was a bigger issue with the module than I first realized; with the latest commit it's again possible to upload attachments/images. Please review.

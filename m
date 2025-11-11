From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf5-threadsafe: 1.14.6 -> 2.1.0
Date: Tue, 11 Nov 2025 09:35:16 +0000
Message-ID: <460534.c3515876831@nixpkgs.nixlore.dev>
In-Reply-To: <460534@nixpkgs.nixlore.dev>
References: <460534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460534#issuecomment-3515876831
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an exciting update, but it breaks several libraries downstream, such as `netcdf` and `h5py`.
Needs further investigation.

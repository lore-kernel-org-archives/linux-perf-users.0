Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797738422;
	b=tc6/JA4nJ7JH8xTLC989lh81PYBdPB7LIh4yKBjFu6kgkZ0MIFBmCnIiGOKWUkgNfF+v
	 ztzcZ208myX8SfPwoXZPU12IdqNDh6wCCTm2lf6HUHdZ+qNq2UlKkz2GCHd8JV4NyX4Hq
	 BZZ3ouYSoLZfnMFcKgYbiKJ6jesM0kZN2+Ov7ECqR0jE80zpEYvSfd7y8rBzpM0knWsj1
	 tDcVUJPyXlPOgpVL1GP/cO5XDG5eCIoBJGBUOGG9GFdqSOkq9czRtUZJLupzCG62Ma22T
	 dl3ZAKGODb4gQCDALvUa7a+IkijmKSodaVJFxLszhWOKIvTX93dsAnb7/LL+djna8rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797738422;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2+18KIkUmv1fDka8v609Slqnk07RW6jSLT0G3trRTAU=;
	b=yv2OAaPXWzgp/yVfWx3yF9dq7sUoo1N21deyPi6qeHyNCjoJ/GuhKDZTwnZ/yZWd/Fej
	 DlmRSqTGRH6W1B6f+Q2ZXPR20WDeZZn6mXe7+H5gLWm4DeaJpKZeyqU0uBKS+fK6+/UIR
	 Z4PqogcIg75XnesqpR1cI/7Jph+uHFZ3e0/IF7pXFT1VD6GlVFZHzmBirImmTkNTIy5Uf
	 M4O35U05xSJSiU4/I5DobA59+k/HpjGR6QhmzVKSijkXo8upESsIigiKTjFeJcHo3uLXe
	 saHsri1t7aoAngea3tbXJ1K3djn4JsC7X52UsmIsKSC79jBR0/fUa0apq78OpuUw0Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RlZkVIeM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F815606A31A
	for <linux-perf-users@vger.kernel.org>; Sun, 20 Dec 2026 03:47:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RlZkVIeM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04C691F000D9;
	Sun, 20 Dec 2026 03:47:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797738422;
	bh=2+18KIkUmv1fDka8v609Slqnk07RW6jSLT0G3trRTAU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RlZkVIeMO5BzmU767qmaXD/WqRyTYCqzapjI4mnqyZa6iQzn6gUXCH3zByEjKJ25i
	 nwqeFsZR3ComxtxOG9rRHJdzn60QywKB74eJpC8xlagYzqkdmp4Hu8KnxkExPvTorm
	 mKLY1lY7LJXTOXOhSz+7VV/hWnAjyqclqAqQ2CyU1VH3wjUgoPT5+WVgqizp8w/qG9
	 ehxF1s7ifewt53h0T7pt8ZMQzp/a43FcFVk7KtzMGJL08LET5JYl+ahQpBOWxjt60Q
	 XPiSL2BNVibQC8y+9zgFQSj762v5JPj3c4LmmeMHZBletl2oI0k7SjlhfzpIIOqZ4I
	 AUhDF/NVOvXaQ==
Message-ID: <sashiko-outbox-280090@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/5] perf data: Add --lazy-load-symbols option to perf
 data convert
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alireza Haghdoost" <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261219-perf-data-pprof-v1-4-c5c33b07f64d@uber.com>
References: <20261219-perf-data-pprof-v1-0-c5c33b07f64d@uber.com>
 <20261219-perf-data-pprof-v1-4-c5c33b07f64d@uber.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 03:47:01 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] perf data: commit message cites perf annotate instead of perf
  top
- [Low] perf data: inaccurate --lazy-load-symbols documentation in
  perf-data.txt
--

commit 8151801e26aedfbaf5e8bc4221272505ca33810a
Author: Alireza Haghdoost <haghdoost@uber.com>

perf data: Add --lazy-load-symbols option to perf data convert

This commit adds the --lazy-load-symbols option to perf data convert and
documents it in perf-data.txt.

> Expose `symbol_conf.lazy_load_symbols` as `--lazy-load-symbols` in
> `perf data convert`, matching `perf report`, `perf script`, and
> `perf annotate`.

[Severity: Low]
Should this cite perf top instead of perf annotate?  perf annotate
(tools/perf/builtin-annotate.c) does not have a --lazy-load-symbols
option; the third existing command that supports it is perf top
(tools/perf/builtin-top.c).

[ ... ]

> diff --git a/tools/perf/Documentation/perf-data.txt b/tools/perf/Document=
ation/perf-data.txt
> index d9cb496189fc1..aef240ffb01e9 100644
> --- a/tools/perf/Documentation/perf-data.txt
> +++ b/tools/perf/Documentation/perf-data.txt
> @@ -39,6 +39,10 @@ OPTIONS for 'convert'
>  --symfs=3D<directory>[,layout]::
>  	Look for files with symbols relative to this directory.
> =20
> +--lazy-load-symbols::
> +	Read symbol names only when they are needed instead of eagerly
> +	loading full symbol tables for every DSO.

[Severity: Low]
Is this description accurate about what --lazy-load-symbols defers?

In tools/perf/util/symbol-elf.c, dso__load_sym_internal() still eagerly
loads the full symbol table for every sampled DSO.  The option only
defers reading and demangling symbol name strings for eligible userspace
ELF DSOs.

Unlike perf-report.txt, perf-script.txt, and perf-top.txt, this also
omits that symbol names are read from the binaries while perf data
convert runs, so the binaries must not change in the meantime and an
unopenable binary results in unknown symbols.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-perf-data-=
pprof-v1-0-c5c33b07f64d@uber.com?part=3D4

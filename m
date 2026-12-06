Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796584216;
	b=I+W09VAv3wn0olGadA/2hKGiK2FTHQqGjjvSYd11ZWfa695mc6WJNZV3XK1ZPpwKlFr7
	 PTTfdCKcDITLdrCY4lmPfCUW8NOWFmMf5jQd9XWusKY2ov/npf4B8Ti+dIfjWuTzd+1a7
	 rWwLx8AheDQPLW+xyY/9se84rATcVDz7IKH0gQPWt1bHsg1xID0ameCNAJcljzPqvEg7N
	 +fwGhmMssxXvyilKOUHpbbAM8FNbDhOm57JWgC4YKF5n9JrNPFJjJeu4Yp3CG8Lbyvf4w
	 0/WvZvzbgQfhSTB60saZkWEy77DkHSwLn6AjLZXmysEKEEDCvGzTI5OZ3bavnQh7qGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796584216;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=sIykLPJIPvE2vBvW0GO1x2Gm81kQWEoRjiArHqNeRQg=;
	b=GVieHDqmh8rXD72XXoGUU7HY4836vIpjbJktrYuECBHJ6/xL2RdeS6iye+dyDR0bk88Y
	 sHyohEQ44/He5WmYM4b7tI505MFN8HcVlRzzlqGi+QXO6bV8XHsGpAZwQLTXS911m+PiR
	 ZNC/BWA1nqlpqigx8yHRP9vAGLpYJ/oG4UAmqxLX/mu4ddP8PujsUuJ6eeex5p1vwMJnb
	 PlTIOlIXkcSLcyXuRxFrzeE0lvZ1iRmMpkTWwGJeDGr5cTmKU42snn+thhQJSPcG445tv
	 9guQn29imhbsOSAY+6hWTagBbi5n2BG1ayX6HsmrKnEtk6D6TtH0CCeLEYKaOYq6LdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T94OGfqc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4AA7606A31F
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 19:10:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T94OGfqc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 985341F0092B;
	Sun,  6 Dec 2026 19:10:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796584216;
	bh=sIykLPJIPvE2vBvW0GO1x2Gm81kQWEoRjiArHqNeRQg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T94OGfqcGzM/W1cZNiygucfrfs0ezmLZzGifGLdzh2O3oCtkxXZ6DqWwjM2URQ6mq
	 SQwmTX8OFsxazd9l+HwD6fezU0kVSu9OWi/3ouHHpLigUo6gsHGcBH73airBjgE2Dz
	 5LNjAP5EwmV/2bXMHwQgTx16sLMjDUNWqW+K/2mNm10Lx8qtlA3s9le9vkxh+UURUp
	 xCiL/EjwPkNNFzvUDK+S1Kf/YGxjNDJid4zru2yr//8Qbq2duhARHYjCqRGjdrxWC3
	 /C84d+QS2wBGtq2Nlqmqf2uwAlda+j+UMA0h2U5PveauPe9uMhoVAvigcw4Xib6bml
	 Wvv+g5Ta9sM8w==
Message-ID: <sashiko-outbox-252755@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 03/12] perf test lazy_load_symbols: Normalize vDSO
 temp path in report diff
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261206190053.3584-4-irogers@google.com>
References: <20261206190053.3584-1-irogers@google.com>
 <20261206190053.3584-4-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 19:10:16 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf: commit message cites nonexistent
  vdso__find_or_create_dso()
--

commit e75e8dba71771813dceac8e84e4fbcf31b257bd3
Author: Ian Rogers <irogers@google.com>

perf test lazy_load_symbols: Normalize vDSO temp path in report diff

This commit normalizes temporary vDSO filenames before comparing eager and
lazy perf report outputs in lazy_load_symbols.sh, and prints a diff snippet
on mismatch.

> When a sample or
> --children callchain frame hits [vdso], vdso__find_or_create_dso() sets
> dso__long_name(dso) to a per-invocation mkstemp() path

[Severity: Low]
There is no vdso__find_or_create_dso() in the tree.  In
tools/perf/util/vdso.c, machine__findnew_vdso() obtains the mkstemp() path
via get_file() and passes it to __machine__addnew_vdso(), which calls
dso__set_long_name().  Should the commit message cite those functions
instead?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206190053.3584=
-1-irogers@google.com?part=3D3

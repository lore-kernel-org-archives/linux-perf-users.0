Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855978;
	b=1XPpg7fDvLXbXpThtf/RKF6ZeSAeSiM7LrhynPjRhTo4bM3OfTbUpurxrnQsGL5S6AQc
	 PYSytge//mqpCE8yPBqwcjAVBtg/UElys73Z6R31nb1oArmpniPUPck4j2rW0tMylOJS8
	 VUv961pQWuYBZ8f8gZpfgho4slvJGEUijgiHeoISrKtmy2t3Nr32wY+OagOvyUU7Kbmy1
	 SKeNNpbxPyueFgOw6REJORi1ASDGPWn1VsVuwExom9aYW7ob2KDu4tewFyCWzEV9eg3W7
	 8MIYE9+iKZmCxrIb1iVmw4wmjlbEpivmfpESewyAPFYfmGQjyY/GctL3kPlc06Em3nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855978;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=l2ZD/jpJCcWBTmg2rx7U2gdLXB0qZaZf79r7b6HAyGA=;
	b=jFCoHE7CCcazmSifhdpDnNbM9RrOAQ2N6Zeji/ncZudJ0CfJQPSsgH6Cpgin5NsaeTZU
	 35vBULTPTNXH3SDPWQuUYLsj+ePrPSZR6Xf8foxQokpRScpUAj3pQST27c08jpmnCxpPJ
	 8SEQLAD1UDPlLolCVZ5IEoUJoSniTwzwNqVQJO4ysKGnxGvsVf+y8jpmDezHGCTVVHHi3
	 Twu6Iq4Fz8YCv9p5t02ElNOzj1UL6ejKLHxlSlN3nznCJi5A0SDL1oH04Zx46SaOn0Nrs
	 3kFLR9TKhEgtKG74ssetW+l9IeXe6s1LdC3ozOYCW6AymEON8I7DMDxrCOHjBuzXDyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DH006UC6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 804FE606A31A
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 22:39:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DH006UC6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F397F1F0092B;
	Wed,  9 Dec 2026 22:39:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796855978;
	bh=l2ZD/jpJCcWBTmg2rx7U2gdLXB0qZaZf79r7b6HAyGA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DH006UC6UqacJUha1ftNu2a3L3Wxi9N1bOxgC2suScbTwzpXF5FOXnEgB3QzGos5Q
	 T4VOwxNUH2qy8ffpccao6MRUP2L9x7jPoHub39DlRR/4JcG5UBJcwuVqnQCr+ggO6d
	 QY12yE4B3S1A0h2EWXPjM3fhYGIBkPLs8IhTvGyMSqdKUiZVnWw9H+Rq9jY9GBAdFl
	 IA7LW9n7tlf3ReZ+uyLuzLfy3c7/ZHWawpZVsOEhPdRegalnOhr4LeLU5Lh7Y7GOHr
	 +LAUAfyS+Wa5DNBJB3B8jemywyTniaoeD0kVp/4v6w54y9vAKitk9EHiD177+RvYTo
	 1awvmxpKsNMUg==
Message-ID: <sashiko-outbox-259812@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/8] perf tests data: Archive a userspace workload
 recording
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaldo Carvalho de Melo" <acme@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261209222838.8086-2-acme@kernel.org>
References: <20261209222838.8086-1-acme@kernel.org>
 <20261209222838.8086-2-acme@kernel.org>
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
Date: Wed, 09 Dec 2026 22:39:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf tests: awk $2 match breaks buildid-list lookup on paths
  with spaces
--

commit 8e8e4ebaf938dc113b39d2b4db0bb22cd4f07a63
Author: Arnaldo Carvalho de Melo <acme@redhat.com>

perf tests data: Archive a userspace workload recording

This commit adds a shell test script under tools/perf/tests/shell/ that
records a userspace workload with an isolated build-id cache, runs perf
archive, and checks that the resulting tarball includes the workload's
build-id entry.

> diff --git a/tools/perf/tests/shell/data_pipeline.sh b/tools/perf/tests/s=
hell/data_pipeline.sh
> new file mode 100755
> index 0000000000000..03f847f69c2e1
> --- /dev/null
> +++ b/tools/perf/tests/shell/data_pipeline.sh
> @@ -0,0 +1,99 @@

[ ... ]

> +	id=3D$(perf --buildid-dir "${cache}" buildid-list -i "${data}" |
> +	     awk -v p=3D"${perf_bin}" '$2 =3D=3D p { print $1 }')
> +	if [ -z "${id}" ]; then
> +		fail "archive: no build id for ${perf_bin} in ${data}"
> +		return
> +	fi

[Severity: Low]
Will this awk match fail if perf_bin is in a path containing spaces?

dsos__fprintf_buildid_cb() prints the build id and full path separated by
spaces without escaping whitespace in the path.  If perf_bin contains a
space, default awk field splitting truncates $2 at the first space, so
$2 =3D=3D p never matches and test_archive() fails with an empty id.

Saving $1, stripping the leading build-id column with
sub(/^[^[:space:]]+[[:space:]]+/, ""), and comparing $0 =3D=3D p avoids
splitting paths with whitespace.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209222838.8086=
-1-acme@kernel.org?part=3D1

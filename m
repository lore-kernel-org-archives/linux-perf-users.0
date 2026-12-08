Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796694089;
	b=4WwkrOuyspDSvORxWUGXOdUp9ySEvXwSnO3aGFICPjxm/OLSM162E84GKoHJhxarlX47
	 FcKSPB9eKaBDQ3SnbpgMn2/LQk7LS5+AcANIvLUz6bl21cWsQRc2yrKgqfniOsSTlyLED
	 D+NN6+Q9s4wF0w5NYmJ2I2fdxCWTENz2bP2XHY1z9Ra+IqkrayKhH++B53CmGlp6ysqZu
	 FsXrlSeCiiic/Wz9nJQnR+C93akL8ElRcwjn+yv2WEUfEYyNJVakBDeSF3acEwMhD8NdT
	 /4MspWKRLJmsZk9ATrMU+DE7HnbkvhMjBWato7RVf8mdzRm4uWjlgbrmhOpQeLW0zlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694089;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=D/w94uVfBQ2N6YmyvOU4jcijVBIYsGT4gLy2IHBScWc=;
	b=ktVq0xEytuNWb2DA3sNUBh+Q/28h5ROxdYWo9IFbzWgUWke95L+bMaTZ2nCGLOXUfduz
	 pmGCHl21Q2BS8TuJK37x+P+h3eYLPQPoGY4ZNIqrDO/yTrdLyWJVsn7GaMRk54GIxJQOf
	 YCscR9vHBnODdoBaBHnuD5p9lXb9JURwOwRUJFR9KTyBH3iIGRHZY8Gmaf7RykYWHyyb2
	 whaEVEKYBPqSgUtc2L8+bWx5Y3zcLsuY/m+Q7CLNROzZoC1Ld3esv+aJVXjFsrRWPCugt
	 RAZcHKJR0fDnTwvyO6QTsPaO7Rixvzf30el6tlH3zXen9VwGzaHQ1GgRE1xBtFffQBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DVxuJVaT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58DDE606A31D
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 01:41:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DVxuJVaT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2295A1F0092B;
	Tue,  8 Dec 2026 01:41:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796694089;
	bh=D/w94uVfBQ2N6YmyvOU4jcijVBIYsGT4gLy2IHBScWc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DVxuJVaTDzePyPy2xl4Y5NDsCJ9lxXxrPn7jvnoChCCQYtaiy7Z3BRfMRBjtdZYZn
	 DEF8T/YT6OeA+FCCnrtSfb0hOClNinaKUmmvoCi48Z/CtAYboK0d7kND+LFSSbACOE
	 is9/R23UMf/54BBJbMQILsot/ql2SZBLtmfeFDpiADwEHXM8BePq+syJII5+tHAQaD
	 nI0N/fVIjj11KOmg05D3wtLhKqvNRcK6v9z8yWcdYnjTapWvgOREfskW4vvbasHcMR
	 V6m2uwb0R1+PTtxZ5BDJxyjmgmpfLiXQLYTj8FCNSoCGr0Xj3Esd3mCnDp1Ts4xJvB
	 bWzlPXPh64g1Q==
Message-ID: <sashiko-outbox-255544@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 5/8] perf tests data: List kernel map build ids
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaldo Carvalho de Melo" <acme@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261208011743.17148-6-acme@kernel.org>
References: <20261208011743.17148-1-acme@kernel.org>
 <20261208011743.17148-6-acme@kernel.org>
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
Date: Tue, 08 Dec 2026 01:41:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf tests: test_buildid_list_kernel_maps() rejects
  /lib/modules paths
--

commit fbe59c67bae406ed8f8c1f914b4b2bb7763e9fe1
Author: Arnaldo Carvalho de Melo <acme@redhat.com>

perf tests data: List kernel map build ids

This commit adds test_buildid_list_kernel_maps() to data_pipeline.sh to
verify the output format and kernel build id reported by perf buildid-list
--kernel-maps.

> diff --git a/tools/perf/tests/shell/data_pipeline.sh b/tools/perf/tests/s=
hell/data_pipeline.sh
> index 11dcf30422518..d33a42abaa235 100755
> --- a/tools/perf/tests/shell/data_pipeline.sh
> +++ b/tools/perf/tests/shell/data_pipeline.sh
> @@ -186,6 +186,48 @@ test_buildid_list_hits() {

[ ... ]

> +test_buildid_list_kernel_maps() {

[ ... ]

> +	# Kernel map lines carry two address columns and a bracketed name.
> +	if grep -vEq '^([0-9a-f]{40})?[[:space:]]+[0-9a-f]+[[:space:]]+[0-9a-f]=
+[[:space:]]+\[[^]]+\]$' "${list}"; then
> +		fail "kmaps: unexpected line format"
> +		head -5 "${list}"
> +		return
> +	fi
> +
> +	if grep -q '/' "${list}"; then
> +		fail "kmaps: a userspace path was listed"
> +		return
> +	fi

[Severity: Medium]
Will these two checks reject valid kernel module paths on systems with
loaded modules?

When perf buildid-list --kernel-maps builds the host maps,
machine__create_modules() -> maps__set_module_path() sets each resolved
module's long_name to its /lib/modules/<version>/ path, and
buildid__map_cb() prints dso__long_name(dso).

On any host with loaded kernel modules installed under /lib/modules/,
those lines neither end in a bracketed name nor lack slashes, causing
data_pipeline.sh to fail.  The commit message makes the same assumption
about bracketed names and paths without slashes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208011743.1714=
8-1-acme@kernel.org?part=3D5

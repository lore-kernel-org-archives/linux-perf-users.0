Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796693931;
	b=cp4MC/Mpa/6V7m5R2y48+QKG7wf1dUBZuj5NRctMFuJo6fTzQiVkGeUR2CrsRf6ogZ1c
	 gSFu0hHzGfsOw73iYML/jqJzodD9ARyJh4s4xP+JI4BKHBQYiI3GuQn+13BbSm8aOjXDA
	 fvzdtIJBVWcMGZANZFAvUXvZmY4w1HJ/WuMxYBob2PMrJjLdu9xBVWFkuTsXPRU/J240R
	 vY0/ZtgNx17fTkmrFb01473iIt64HRMN6BLefeDIyIQCJSQsumkASeW/8MxCULrRNmxVQ
	 863s2NFawDHEvXmejRBeLOTFWvHeJgNZC7jQ0YEg3R/ZHmfKnzAndVEQUS3rH/H7jPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693931;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AC642gQbspQsWwAUZPq/iQ+0GSBDzRfYQaJQak403rc=;
	b=mQFB5l4RDbGYyF5xry4/bJS637Ecad5h+ySjVGdd0Xg/mxnBmuAoRtCR0H5iyvHzdqNo
	 L6KBzHJcnmJ/xdY5ycSussxu5MONAfAFh6A8dZjAl1FY8GhlBFLDi8h8GAsu5xDIBUj9p
	 xGoIRtJJZZLXwNLemJSnLMX3L4UiQqQmSPyvwQLPgOszhRwxghRDYaNtBEqmiOjZZN53P
	 38aumZ+x9ErOUMhB4I/ExGwJHK7ZRBIlrya4rPd90yukTFy1XBPrB4Iqcbt8EN8m1NWtn
	 l41Eb2tV4s3eZ3iWZFZpzvRh9G7DU82ygPLNb+GJqtntSuWV6tNhjxwcLCQ8dOklGJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TwVoD1Rx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC4E0606A32D
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 01:38:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TwVoD1Rx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A12981F00936;
	Tue,  8 Dec 2026 01:38:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796693930;
	bh=AC642gQbspQsWwAUZPq/iQ+0GSBDzRfYQaJQak403rc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TwVoD1RxZy6U4tPiBBF+iC3x6EApKP4Si4KMEPd09T+3ecOipSzL2aNSwwZwS0Cbw
	 oytLPKWcurcB9+ii+BQKAVE/2Ay8HUpYnC6QMa1qYe/YZuchYBAUGAwMJsTKI3dwl/
	 gk2/JJH2WgoYEkEfD8zmiB+dbL1SkMvuo9zmcqMpjInqm4Yv6MuS9vGBCu0vg9AxQA
	 bHcFGlrtU5cI3/WxY4ZSdpJQRif03WbOPKw/yNzWGQHYmBmyeg93QjyFJEnoMW8f0g
	 YBeijP0eDBL7w0gRin5NmNOFbFBAZ/owc0ZB6Q5LEcLrfWLmYXMDJBiCLrz5IJSCS/
	 7V1UzWD+3c/Qw==
Message-ID: <sashiko-outbox-255530@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 2/8] perf tests data: Check build-id cache missing
 entries
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaldo Carvalho de Melo" <acme@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261208011743.17148-3-acme@kernel.org>
References: <20261208011743.17148-1-acme@kernel.org>
 <20261208011743.17148-3-acme@kernel.org>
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
Date: Tue, 08 Dec 2026 01:38:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf tests: grep fails on short build-ids in
  test_buildid_cache_missing()
--

commit 8be865aabbee61e22d4ba21b20042d934be7b8d2
Author: Arnaldo Carvalho de Melo <acme@redhat.com>

perf tests data: Check build-id cache missing entries

This commit adds test_buildid_cache_missing() to the perf data pipeline
shell test to verify that perf buildid-cache --missing reports an
uncached workload binary and stops reporting it once added to the cache.

> diff --git a/tools/perf/tests/shell/data_pipeline.sh b/tools/perf/tests/s=
hell/data_pipeline.sh
> index beaa2fe8eedde..11cd065d04e99 100755
> --- a/tools/perf/tests/shell/data_pipeline.sh
> +++ b/tools/perf/tests/shell/data_pipeline.sh
> @@ -39,6 +39,52 @@ if ! perf test -w noploop >/dev/null 2>&1; then
>  	exit 2
>  fi
> =20
> +test_buildid_cache_missing() {

[ ... ]

> +	# The build id column of the row whose path is the perf binary.
> +	id=3D$(perf --buildid-dir "${cache}" buildid-list -i "${data}" |
> +	     awk -v p=3D"${perf_bin}" '$2 =3D=3D p { print $1 }')
> +	if [ -z "${id}" ]; then
> +		fail "missing: no build id for ${perf_bin} in ${data}"
> +		return
> +	fi
> +
> +	perf --buildid-dir "${cache}" buildid-cache --missing "${data}" \
> +		> "${missing}" 2>/dev/null ||
> +		{ fail "missing: perf buildid-cache --missing failed"; return; }
> +
> +	grep -Fq "${id} ${perf_bin}" "${missing}" ||
> +		{ fail "missing: ${id} ${perf_bin} not reported"; return; }
> +
> +	perf --buildid-dir "${cache}" buildid-cache -a "${perf_bin}" ||
> +		{ fail "missing: cannot add ${perf_bin} to the cache"; return; }
> +
> +	perf --buildid-dir "${cache}" buildid-cache --missing "${data}" \
> +		> "${missing}" 2>/dev/null ||
> +		{ fail "missing: perf buildid-cache --missing failed after add"; retur=
n; }
> +
> +	if grep -Fq "${id} ${perf_bin}" "${missing}"; then
> +		fail "missing: ${id} still reported after adding ${perf_bin}"
> +		return
> +	fi

[Severity: Medium]
Will these grep -Fq "${id} ${perf_bin}" checks fail when the perf binary
has a build-id shorter than 40 hex characters?

dsos__fprintf_buildid_cb() formats each entry with "%-40s %s\n",
right-padding shorter build-ids with spaces.  On builds linked with
ld.lld (--build-id=3Dfast emits 16 hex characters), multiple spaces
separate the build-id from the path, while awk strips them from id.

The first grep -Fq then fails the test falsely, and the second grep -Fq
would silently miss a short build-id still reported after adding
perf_bin to the cache.  Matching fields with awk ($1 =3D=3D id && $2 =3D=3D=
 p)
handles any build-id length.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208011743.1714=
8-1-acme@kernel.org?part=3D2

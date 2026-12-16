Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457899;
	b=16VYo88I//fyPN6InMqixKcPY7lgWFvSrTqSnraFoOAdIILKlthUPBUr3hMtjrx7EvU1
	 lhDjkFU4EO/W4vKrYTXWjpMBFlb4Rk6gRZ77qi2MKEPh7c56DQOHSkqvNJXbv38TFWnw/
	 Ycf5mJaijWWDgx4OLOhTjiB5kg+Uyovzq6aLAHCgXuv17YrxFk/iGYpptilG7rTs6L140
	 VVd3ct7mpF9IfdSHyG4GBMOTIXcra1JQ5xF0SRy5PW6FEIJmpg2/cnnmpD/OqzZxeKWF9
	 tdb/Ln+V3BEFGU1f8N63gqvy4aO9+M7Clt4y0wpCFFnK0x5E/2mO4+Bfj7904eBf+Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457899;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CI/wNvX8lmXWkNcgnRt8w35ytgYCJEG66JCaljLeAdQ=;
	b=TFlaYDg6HF/7E4qwvTw0GEax/12xHXEVQHDZRVChF3tDcHaiI6ml5XyGv6E4IXSL49s2
	 34VzeMXv/DA89FWfdBcuAmdMiFVNe9+UZZwiuEeW4IRftj6sUBuRciDw4TbImo7Np10/7
	 Yqg8vBZohv17KORUoU5Obv4XN6B6YRhHoNguFwvYWDyc6zNFEQRlRcd2m+y6DVwP/kGME
	 ZboJuFxWDbHYzAgqmbMhVByAJma0Q91q25W+pPmZeER56HTDu1c2+xVJxkZpBRn8UwIkL
	 yv/3RCWWcIRfSkYU4Es18yAmo02Mvao4NiLFDRzU22dkGWN1vMc0+1j/DyS2Vq/RVZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Pl/HO+ND";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79F6F606A31D
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 21:51:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pl/HO+ND
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 007781F00936;
	Wed, 16 Dec 2026 21:51:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797457899;
	bh=CI/wNvX8lmXWkNcgnRt8w35ytgYCJEG66JCaljLeAdQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Pl/HO+NDeMx4VOc0t4h/YTEZnsRk1Nvs5deqkjDhs5X04liZAj3mQUUttKzbxrQq+
	 NscUe4afd3V8m8bgrbE2mD2lx5mT79G5arjj3wE5llv5yXDgH2OiyrSZDqYd044o8c
	 zkQ8n30zSAmWOzSDuhT2YRtv9VxM2i6MatmMS26SV7Hl52TPc9PL+oHFdZSMLFAmaW
	 YbJqN34CDaYXKjnHT6k+oYrswQUMRU/RDwzDQnVKhEmnFr1t7RxD36/xFm33fTFVLc
	 nhd5IRwp2DDofSFSlLkav8bPgCSlJWSUUTkE3ZxKZN2mzLkHghdJNTsWFXtrRqCp53
	 4i5VzrNVVvw9A==
Message-ID: <sashiko-outbox-274027@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 19/29] perf test: Add tests for multiple binary types
 in DSO data cache
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namhyung Kim" <namhyung@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261216210357.1287996-20-namhyung@kernel.org>
References: <20261216210357.1287996-1-namhyung@kernel.org>
 <20261216210357.1287996-20-namhyung@kernel.org>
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
Date: Wed, 16 Dec 2026 21:51:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf test: test__dso_data_multi_type() lacks RLIMIT_NOFILE
  isolation
--

commit 3b2d24c34b52e1e52c9291d09c1a80950ef3a94d
Author: Namhyung Kim <namhyung@kernel.org>

perf test: Add tests for multiple binary types in DSO data cache

This commit adds two unit tests in tests/dso-data.c covering multiple binary
types on a single DSO, including separate sizes, file descriptors, caches,
error statuses, and eviction at the open file descriptor limit.

> diff --git a/tools/perf/tests/dso-data.c b/tools/perf/tests/dso-data.c
> index 5f1f379abc144..0c45a1528cf5f 100644
> --- a/tools/perf/tests/dso-data.c
> +++ b/tools/perf/tests/dso-data.c

[ ... ]

> @@ -413,10 +418,412 @@ static int test__dso_data_reopen(struct test_suite=
 *test __maybe_unused, int sub

[ ... ]

> +static int test__dso_data_multi_type(struct test_suite *test __maybe_unu=
sed,
> +				     int subtest __maybe_unused)
> +{

[ ... ]

> +	if (!mkdtemp(symfs)) {
> +		perror("mkdtemp failed");
> +		return TEST_FAIL;
> +	}
> +
> +	reset_fd_limit();

[Severity: Low]
Can test__dso_data_multi_type() fail when test__dso_data_reopen() leaves
RLIMIT_NOFILE lowered?

Under perf test -F, subtests run in the same process and
test__dso_data_reopen() lowers RLIMIT_NOFILE to new_limit(3) without
restoring it.  With only two open fds (e.g. stdout closed), rlim_cur is
left at 5, so reset_fd_limit() makes get_fd_limit() compute fd_limit =3D 2.

Opening DSO_BINARY_TYPE__FEDORA_DEBUGINFO while
DSO_BINARY_TYPE__SYSTEM_PATH_DSO is open then hits may_cache_fd()
returning false and evicts the DSO, failing the dso__data_is_open()
check.

Saving and restoring RLIMIT_NOFILE in test__dso_data_reopen(), or
ensuring a sufficient limit here, would avoid this false failure.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216210357.1287=
996-1-namhyung@kernel.org?part=3D19

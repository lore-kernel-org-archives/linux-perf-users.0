Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458161;
	b=tuK4ARTl5S5keqvpqmwgGnD2A/wbmq5BZ8qOPbxQI27aFoTxW7BlPTOCljm0sVfQ2CCA
	 tQbQK6GOR5z3FPcuM0hXmbniymmC7pCyIt/2INybeSUkhoTPSjShTDEWic+4eVkEc8CMM
	 t7l7nceUrU00f0kjimNjg+LnFCI+ciYIHxW0/icsje1TtdHXiwLMdQdf4fkgS8wPUSt2k
	 H62PJEqah/8J+lbPNGhPOcFdSliAXe5C3o4E8xwwaOw/42BUfm8v74jiZVnqEynSMoJiv
	 +J7eD8p77sWL9IhfGEJ9zlkl0kUmq+848pyPik3ktw+1QSDZ3SyvV4I9QRNtMwxW+ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458161;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YWRRBfZBrK+fcrXSKzVqQ7z+6uHgzSbHRoRWt5DmUT4=;
	b=gQ/Zaqs51/R62KiseWhQLXrth7UgyZAsZkGBq35zMVr2dh8jTfHkMZ8+fa3RsnJpk+69
	 UVs139l64JtzlZq5U7GVX1jITxm5q/Ai7USYI9z6B1T3f6xAQCtNoIoXB/Hp8lg6DaB62
	 08HFexuaQG17vNDQB5k4kHqqzUOaZWOQhx/phX1jw6Re9YY0shpnbV5ZobsKWXLg831h5
	 Rc1kJkURKgKDNfLL1XH5tVMaL8l0BDFO05ay/3f+d+T97RjJR2tNXIac0trMVuj2o0cSd
	 pMcJeiD1jTWDP7aBEN6StYTBAv0ILPT4C38qhT4SA0fvoefuOi7CAXRMCRfqF0z2AkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nP5ZwCfy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7299F606A33A
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 21:56:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nP5ZwCfy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23B5A1F00936;
	Wed, 16 Dec 2026 21:56:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797458161;
	bh=YWRRBfZBrK+fcrXSKzVqQ7z+6uHgzSbHRoRWt5DmUT4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nP5ZwCfyvDiFwcjQaVlajAnw80H4iJItVSoh8aIltB21+49YoBK1WIHMhaOmDFh3o
	 Ei9QnBxb9TzDRYz7JX7LO3OGd5XWge1VDClje5ZDzgmCYjVGfuHIkQRKZ1tWrcDNnf
	 Y66SUqxT6VNn8Afk9fzo/klDLKdKmgQHOjJo8gvLRwIAz3NKupnfehQV/vwD1SyCOa
	 CGW1aEfpBPXgPlYs51GQ1mGSmaejNtpadK4o95FeXi5R6u88Clv/W0dJV9DYJHQKXB
	 yIgrJyejFdoPG5M8+SYuG/dQovb/Qs+qknZrB6COe8TpeIsg5N2+iwPhhXDPjBZyvu
	 D+sc83LHPukig==
Message-ID: <sashiko-outbox-274041@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 23/29] perf dso: Order dso__lock() before
 dso__data_open_lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namhyung Kim" <namhyung@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261216210357.1287996-24-namhyung@kernel.org>
References: <20261216210357.1287996-1-namhyung@kernel.org>
 <20261216210357.1287996-24-namhyung@kernel.org>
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
Date: Wed, 16 Dec 2026 21:56:00 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf dso: NOT_FOUND status poisoning blocks
  __dso__find_binary_type() retries
- [Medium] perf dso: unbounded __dso__find_binary_type() retries thrash
  FD cache on EMFILE
--

commit e7287f5f86f212b3e7072f0b719537e081f24280
Author: Namhyung Kim <namhyung@kernel.org>

perf dso: Order dso__lock() before dso__data_open_lock

This commit establishes a canonical dso__lock() -> dso__data_open_lock
ordering by re-acquiring both locks in order inside try_to_open_dso() and
extracting try_to_open_dso_locked().  It also narrows dso__data_open_lock
in __dso__find_binary_type() to EMFILE retries and stops setting
bintype_searched on transient EMFILE failures.

> diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> index 661dc2aa0fd4b..3de636379aab6 100644
> --- a/tools/perf/util/dso.c
> +++ b/tools/perf/util/dso.c

[ ... ]

> @@ -1042,17 +967,17 @@ static int __dso__find_binary_type(struct dso *dso)
>  	mutex_unlock(dso__lock(dso));
> =20
>  	if (ret =3D=3D -1 && retry++ < FIND_MAX_RETRY) {
> +		mutex_lock(&dso__data_open_lock);
>  		if (dso__data_open_cnt) {
>  			close_first_dso();
> +			mutex_unlock(&dso__data_open_lock);
>  			goto again;
>  		}
> +		mutex_unlock(&dso__data_open_lock);
>  	}
> =20
>  	if (ret =3D=3D -1) {
>  		mutex_lock(dso__lock(dso));
> -		if (!dso__bintype_searched(dso) &&
> -		    dso__binary_type(dso) =3D=3D DSO_BINARY_TYPE__NOT_FOUND)
> -			dso__set_bintype_searched(dso);
>  		ret =3D dso__binary_type(dso);
>  		mutex_unlock(dso__lock(dso));
>  	}

[Severity: Medium]
Can leaving bintype_searched unset here still permanently block retries
because callers pass the returned DSO_BINARY_TYPE__NOT_FOUND to
dso__data_read_offset()?

When __dso__find_binary_type() hits EMFILE, callers like thread__memcpy()
pass the returned DSO_BINARY_TYPE__NOT_FOUND to dso__data_read_offset().
try_to_open_dso_locked() maps it to -ENOENT and set_open_status()
permanently sets DSO_DATA_STATUS_ERROR for DSO_BINARY_TYPE__NOT_FOUND.

Once that bit is set, thread__memcpy() and similar callers check
dso__data_status(dso, dso__binary_type(dso)) =3D=3D DSO_DATA_STATUS_ERROR
upfront and bail out before calling dso__find_binary_type() again, even
after fd pressure clears.  Avoiding status_error updates for
DSO_BINARY_TYPE__NOT_FOUND would let those callers retry.

[ ... ]

> @@ -1063,16 +988,10 @@ static int __dso__find_binary_type(struct dso *dso)
> =20
>  enum dso_binary_type dso__find_binary_type(struct dso *dso)
>  {
> -	int ret;
> -
>  	if (dso__bintype_searched(dso))
>  		return dso__binary_type(dso);
> =20
> -	mutex_lock(&dso__data_open_lock);
> -	ret =3D __dso__find_binary_type(dso);
> -	mutex_unlock(&dso__data_open_lock);
> -
> -	return ret;
> +	return __dso__find_binary_type(dso);
>  }

[Severity: Medium]
Under persistent EMFILE, does removing dso__set_bintype_searched() without
a cross-call retry cap thrash the global DSO fd cache?

Hot-path callers without a dso__data_status() guard, such as
find_proc_info() during DWARF unwinding, will miss the lockless fast path
on every call.  Each call then re-runs __dso__find_binary_type() and evicts
up to FIND_MAX_RETRY cached DSO fds via close_first_dso().

Tracking a per-DSO EMFILE retry count across calls, like
entry->emfile_retries, would bound both the slow-path work and cache
evictions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216210357.1287=
996-1-namhyung@kernel.org?part=3D23

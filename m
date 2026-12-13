Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797135617;
	b=HTYhe5OKssIsiFFjO1bZjF+UPg18cRX/2CVq9v6nDyAefeQw/iOJ9hNmaYtAXIKTCf58
	 CmYKGQbfQT55QxIbEGDw546msQpJZe3/UGjXHR0v4CWFdQysquPpYBIN32qUHTKD0S6Ue
	 +Hxv9eKB7zt/J3qmvU1BiUbdA1nz6tUe2TysFulHcy0EqUAQU7bayz9+60/+9IumBGy53
	 2MCT+uJxFWxK4s9lRYZG8AEWV33+ojoAM3PYLuXuZTed8VJRMb00/G3ERPCvtxbokv6up
	 zYMVilocTsTDnbXzc65tyR7pvPNtvTRLHLT0SNUn+i7KWSU9yCd+KrFkED3n43crsNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797135617;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wRhEvLFC/NC8B0VZk5Ig74yE98fU8NWbDR6u2OrV5L0=;
	b=3DRIz/p8GUbvI0uoFsWSrNfL4/R6H5BR+JpuoUBxk+Xy/1p97h1Zvvmol2bWI57CXQRl
	 1J34k1bL3OTJbKUliHkrbpcSiFZDQ57UrYeIQRF4Cc/7hnMMU3QdtxcYe5+FaU3LpqRJf
	 /DnHUQc1CZEV+F1uhUXNLetB68MIQrV/V9OO7eoaOnpssS9T2k/oIcRlZcBGHrFWx34Q9
	 BKc7Qv0jfbiTuMc7BpwxwOdwBfrQnvUXoXnRkO7l8dUt49egXcooSa3cn/3dvz2AHOx5t
	 P113cZXn94tPqWi1tFaXNitugVAzOMKes9a/U7yXr7y+ongaJscfXYjgf2lXliT3vzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BEv5HQpk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC5D5606A31D
	for <linux-perf-users@vger.kernel.org>; Sun, 13 Dec 2026 04:20:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BEv5HQpk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AB471F01562;
	Sun, 13 Dec 2026 04:20:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797135617;
	bh=wRhEvLFC/NC8B0VZk5Ig74yE98fU8NWbDR6u2OrV5L0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BEv5HQpk/ixnf3wnkvPeCnAZEL0lAULru6qsKwF2RSP58oI8PY2ABfdZMc+keE7T0
	 WeH62hI2ffby25IsQTwY6tA3Q8M1269cRTqA9ABUA269VjUWSWt1foIQTniL4BbQF5
	 WbJYZ363Z3/MIbc+3o5KFFSVTuoQ6FVJIk/3qUfcc6GEWAESVGH1ioPG7V92Yy/wie
	 Nzq78eRwzmzWhJxSmDCuv30kxB3XdjN7QdsYXsMomk0eMN+FSYKgPavh19BH6Xvg+9
	 enc/wJDKV2tWGbHSR6HrC9OiWBCDkHQTx67VqegzmfMbACecl5LBpd1tUupWt2Twlg
	 u0JHXwAYasPIg==
Message-ID: <sashiko-outbox-266271@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf/core: avoid 32-bit overflow in
 perf_mux_hrtimer_interval_ipi()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jingyi Sun" <1045704958@qq.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <tencent_52F81A349F969253637772DD990A31A12B07@qq.com>
References: <tencent_52F81A349F969253637772DD990A31A12B07@qq.com>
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
Date: Sun, 13 Dec 2026 04:20:16 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] perf/core: Fixes trailer cites 3bbd85b2f67a instead of
  62b856397927
- [Low] perf/core: commit message cites nonexistent
  perf_mux_hrtimer_init()
- [Low] perf/core: open-coded ms-to-ktime conversion instead of
  ms_to_ktime()
--

commit 01f7594212909d4dcce2e202e1b24204f943ca14
Author: Jingyi Sun <1045704958@qq.com>

> perf/core: avoid 32-bit overflow in perf_mux_hrtimer_interval_ipi()
>
> In perf_mux_hrtimer_interval_ipi(), ms is typed as int and NSEC_PER_MSEC
> is 1000000L.  On 32-bit architectures, NSEC_PER_MSEC * ms is evaluated in
> signed 32-bit arithmetic before being passed to ns_to_ktime().
>
> Because perf_event_mux_interval_ms_store() accepts any positive int from
> sysfs, writing any value >=3D 2148 (~2.15 seconds) overflows signed 32-bit
> long (e.g. 3000 ms becomes -1,294,967,296 ns) and installs a negative
> hrtimer interval.
>
> Store pmu->hrtimer_interval_ms in a u64 before multiplying by
> NSEC_PER_MSEC, matching perf_mux_hrtimer_init() just above.

[Severity: Low]
Minor commit message detail: the function above is named
__perf_mux_hrtimer_init(), not perf_mux_hrtimer_init().

> Fixes: 3bbd85b2f67a ("perf: Fix racy update of cpc->hrtimer_interval")
> Cc: stable@vger.kernel.org
>
> Signed-off-by: Jingyi Sun <1045704958@qq.com>

[Severity: Low]
Commit 3bbd85b2f67a ("perf: Fix racy update of cpc->hrtimer_interval")
only moved this int multiplication from perf_event_mux_interval_ms_store()
into perf_mux_hrtimer_interval_ipi().  Because this patch is marked for
stable, pointing at it would omit older stable branches that also have
the 32-bit overflow.  Should this instead be:

  Fixes: 62b856397927 ("perf: Add sysfs entry to adjust multiplexing interv=
al per PMU")

> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index 6ae321921b31d..e66da0fef3bc7 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -1369,7 +1369,7 @@ static int perf_mux_hrtimer_interval_ipi(void *arg)
>  {
>  	struct pmu *pmu =3D arg;
>  	struct perf_cpu_pmu_context *cpc =3D this_cpc(pmu);
> -	int ms =3D pmu->hrtimer_interval_ms;
> +	u64 ms =3D pmu->hrtimer_interval_ms;
> =20
>  	cpc->hrtimer_interval =3D ns_to_ktime(NSEC_PER_MSEC * ms);
>  	return perf_mux_hrtimer_restart(cpc);

[Severity: Low]
Could this use ms_to_ktime(pmu->hrtimer_interval_ms) instead of a local
u64 variable and ns_to_ktime(NSEC_PER_MSEC * ms)?  ms_to_ktime() in
include/linux/ktime.h already widens its argument to u64 before
multiplying by NSEC_PER_MSEC.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_52F81A349F9=
69253637772DD990A31A12B07@qq.com?part=3D1

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270416;
	b=PvwfuNk3OGwigtOsQADx+yYJwqThntPtbkLWfdhPZ9TmFb094YP6dyJ9dgeno6YJhBLx
	 pyeAEQxaGSTmWz6kv1GmqStGxF6JPQUYpi86T+KVKlTA+PZReyhHKjqA0x6ibsHLpxodA
	 J8aM0PEFh8tc2AUv9CrnRzwK127hIhNAW8xP77huWJA4i9Qgr512MtBDsK4+lRqOnSDF1
	 khC8/w+/jTEeUN9qG01UkhQR7tVOIbobUsTvESRxKvi46APlbLv+0EOYQNvLZ+63BS+1Z
	 Mmy66MvODQYF3wbMdqo8gNgeCdC2trkTySMV/Ab/Pi2w681o9utfho+0Su/d/6YIl/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270416;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YeRTfMPgXrciVr9gMw4aFr77XcNWYDrYwHCgwPplL/o=;
	b=GUSEuSENl+BHVNUfB8sQvrSO2u5fU1EPwS8/rrEISOdKKu6wrJyrXT/kiJUugFHc0y1o
	 kckHC1UAJIET+algok+a8akd64T/yVHWw4QLSCR+LV8gyFgmb8ImF3f9T3/9eD5djYyA8
	 viOqWeayuo5hDFn/IOk9lUS0SpNRi9hlbYhV8IVHhmZU6HS6Eaj2EWZrxITtue3n6tpLl
	 1ncJ0TGLzQtC4trnprvZuRChEXMawN+lrcsf/Jdk/Ph1pg/7PAdqdbYBSFKoNRsCVNsTf
	 igMN6xS6lXeI0b6O030pjNrQAd2hY1y2f2baMYUJrULINjFyB07PauI8jb7RcsQLpLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cah9bFBy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2B4C606A31F
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 17:46:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cah9bFBy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6B3B1F00936;
	Mon, 14 Dec 2026 17:46:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797270415;
	bh=YeRTfMPgXrciVr9gMw4aFr77XcNWYDrYwHCgwPplL/o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cah9bFByBgit0+uhMoYWGUKuqa6DHFSSYJHpUFlhBolcDpZDlPsckcfAeoXxtwyGn
	 o7lZHB9RyAP7wAkLWF9AHnGzstQJIUGep7Vr/7FFWB3Pg3W0H/kOKR372oY2ScofzF
	 BmbBTQDSH1pPmDgekeIx1VW8xEPNt50EsPYXM+g1yEC9PLGNMiVfrsf6QzYEnN/C1c
	 l1tO2G0K4jUacxBeW2ArRaxMMLRWxd9A4Cdi4cyd2YLh4WzU1Tj/toVM4Rz0F8hUHr
	 JnIxX3Aqk7DR3z6MSIud4G63W7UiGrB6hg/jzCx+pK6fQrm06a1/ecCEWwgJzpvm2i
	 G3MYHBx7qpnqQ==
Message-ID: <sashiko-outbox-269190@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 05/16] perf pmus: Introduce struct perf_pmus and
 perf_env__pmus()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214171845.152676-6-irogers@google.com>
References: <20261214171845.152676-1-irogers@google.com>
 <20261214171845.152676-6-irogers@google.com>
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
Date: Mon, 14 Dec 2026 17:46:55 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf pmus: recursive pmus->lock deadlock/overflow in extended
  type check
- [Low] perf pmus: perf_pmus__clear() skips mutex_init() on zeroed
  struct
--

commit 9ff5a5e8d51dd7442b75f562f6b38a435f0cd542
Author: Ian Rogers <irogers@google.com>

perf pmus: Introduce struct perf_pmus and perf_env__pmus()

This commit moves the static global PMU lists and cached state from pmus.c
into a struct perf_pmus embedded in struct perf_env, accessed via
perf_env__pmus(), and updates the PMU helper functions to take a
struct perf_pmus pointer.

> diff --git a/tools/perf/util/pmus.c b/tools/perf/util/pmus.c
> index 03d79ec5037f8..424afc05b9e04 100644
> --- a/tools/perf/util/pmus.c
> +++ b/tools/perf/util/pmus.c

[ ... ]

> @@ -132,33 +130,60 @@ int pmu_name_cmp(const char *lhs_pmu_name, const ch=
ar *rhs_pmu_name)
>  	return lhs_num < rhs_num ? -1 : (lhs_num > rhs_num ? 1 : 0);
>  }
> =20
> -void perf_pmus__destroy(void)
> +void perf_pmus__init(struct perf_pmus *pmus)
> +{
> +	INIT_LIST_HEAD(&pmus->core_pmus);
> +	INIT_LIST_HEAD(&pmus->other_pmus);
> +	atomic_init(&pmus->read_pmu_types, 0);
> +	pmus->num_core_pmus =3D 0;
> +	atomic_init(&pmus->extended_type, PERF_PMUS_EXTENDED_TYPE_UNKNOWN);
> +	mutex_init(&pmus->lock);
> +}
> +
> +void perf_pmus__clear(struct perf_pmus *pmus)
>  {
>  	struct perf_pmu *pmu, *tmp;
> =20
> -	list_for_each_entry_safe(pmu, tmp, &core_pmus, list) {
> -		list_del(&pmu->list);
> +	if (!pmus->core_pmus.next || !pmus->other_pmus.next) {
> +		INIT_LIST_HEAD(&pmus->core_pmus);
> +		INIT_LIST_HEAD(&pmus->other_pmus);
> +	} else {
> +		list_for_each_entry_safe(pmu, tmp, &pmus->core_pmus, list) {
> +			list_del(&pmu->list);
> =20
> -		perf_pmu__delete(pmu);
> -	}
> -	list_for_each_entry_safe(pmu, tmp, &other_pmus, list) {
> -		list_del(&pmu->list);
> +			perf_pmu__delete(pmu);
> +		}
> +		list_for_each_entry_safe(pmu, tmp, &pmus->other_pmus, list) {
> +			list_del(&pmu->list);
> =20
> -		perf_pmu__delete(pmu);
> +			perf_pmu__delete(pmu);
> +		}
>  	}
> -	read_pmu_types =3D 0;
> +	atomic_store_explicit(&pmus->read_pmu_types, 0, memory_order_release);
> +	pmus->num_core_pmus =3D 0;
> +	atomic_store_explicit(&pmus->extended_type, PERF_PMUS_EXTENDED_TYPE_UNK=
NOWN,
> +			      memory_order_relaxed);
>  }
> =20
> -static struct perf_pmu *pmu_find(const char *name)
> +void perf_pmus__exit(struct perf_pmus *pmus)
> +{
> +	if (!pmus->core_pmus.next || !pmus->other_pmus.next)
> +		return;
> +
> +	perf_pmus__clear(pmus);
> +	mutex_destroy(&pmus->lock);
> +}

[Severity: Low]
If perf_pmus__clear() is called on a zero-initialized struct perf_pmus, does
this branch clear the uninitialized sentinel without initializing pmus->loc=
k?

Initializing core_pmus and other_pmus sets their next pointers to non-NULL
while leaving pmus->lock zero-filled, so a subsequent
perf_pmus__supports_extended_type() or perf_pmus__exit() will pass an
uninitialized mutex to mutex_lock() or mutex_destroy().  Calling
perf_pmus__init(pmus) and returning here would match perf_pmus__add_test_pm=
u().

Similarly, perf_pmus__exit() destroys pmus->lock without resetting the list
heads to NULL, so its sentinel guard cannot catch a repeated exit call.

[ ... ]

> @@ -820,67 +891,79 @@ void perf_pmus__print_raw_pmu_events(const struct p=
rint_callbacks *print_cb, voi

[ ... ]

> -static bool __perf_pmus__supports_extended_type(void)
> +static bool __perf_pmus__supports_extended_type(struct perf_pmus *pmus)
>  {
>  	struct perf_pmu *pmu =3D NULL;
> =20
> -	if (perf_pmus__num_core_pmus() <=3D 1)
> +	if (perf_pmus__num_core_pmus(pmus) <=3D 1)
>  		return false;
> =20
> -	while ((pmu =3D perf_pmus__scan_core(pmu)) !=3D NULL) {
> -		if (!is_event_supported(PERF_TYPE_HARDWARE, PERF_COUNT_HW_CPU_CYCLES |=
 ((__u64)pmu->type << PERF_PMU_TYPE_SHIFT)))
> +	while ((pmu =3D pmu_scan_core(pmus, pmu)) !=3D NULL) {
> +		if (!pmu->from_env &&
> +		    !is_event_supported(PERF_TYPE_HARDWARE,
> +					PERF_COUNT_HW_CPU_CYCLES |
> +					((__u64)pmu->type << PERF_PMU_TYPE_SHIFT)))
>  			return false;
>  	}
> =20
>  	return true;
>  }
> =20
> -static bool perf_pmus__do_support_extended_type;
> -
> -static void perf_pmus__init_supports_extended_type(void)
> +bool perf_pmus__supports_extended_type(struct perf_pmus *pmus)
>  {
> -	perf_pmus__do_support_extended_type =3D __perf_pmus__supports_extended_=
type();
> +	enum perf_pmus_extended_type extended_type =3D
> +		atomic_load_explicit(&pmus->extended_type, memory_order_acquire);
> +
> +	if (extended_type =3D=3D PERF_PMUS_EXTENDED_TYPE_UNKNOWN) {
> +		mutex_lock(&pmus->lock);
> +		extended_type =3D atomic_load_explicit(&pmus->extended_type, memory_or=
der_relaxed);
> +		if (extended_type =3D=3D PERF_PMUS_EXTENDED_TYPE_UNKNOWN) {
> +			extended_type =3D __perf_pmus__supports_extended_type(pmus)
> +				? PERF_PMUS_EXTENDED_TYPE_SUPPORTED
> +				: PERF_PMUS_EXTENDED_TYPE_NOT_SUPPORTED;
> +			atomic_store_explicit(&pmus->extended_type, extended_type,
> +					      memory_order_release);
> +		}
> +		mutex_unlock(&pmus->lock);
> +	}
> +
> +	return extended_type =3D=3D PERF_PMUS_EXTENDED_TYPE_SUPPORTED;
>  }

[Severity: Medium]
Can perf_pmus__supports_extended_type() recursively re-enter pmus->lock when
probing a hybrid system?

On a host with more than one core PMU, if the initial extended-type probe in
is_event_supported() receives -EINVAL from sys_perf_event_open() (for examp=
le
on kernels without extended PMU type support, or hybrid PMUs that reject
exclude_guest=3D0 on the first attempt), missing-feature detection resolves=
 the
standalone evsel's PMU against host_env()->pmus while pmus->lock is held and
pmus->extended_type is still PERF_PMUS_EXTENDED_TYPE_UNKNOWN:

perf_pmus__supports_extended_type(pmus)
  mutex_lock(&pmus->lock)
  __perf_pmus__supports_extended_type(pmus)
    is_event_supported(PERF_TYPE_HARDWARE, ...)
      evsel__open() -> evsel__open_cpu()
        sys_perf_event_open() -> -EINVAL
        evsel__detect_missing_features()
          evsel__detect_missing_pmu_features()
            evsel__find_pmu()
              perf_pmus__find_by_attr(pmus, ...)
                perf_pmus__supports_extended_type(pmus)
                  mutex_lock(&pmus->lock)  <-- re-enters held mutex

In NDEBUG or musl builds this deadlocks permanently.  In default glibc buil=
ds
with error-checking mutexes, mutex_lock() logs EDEADLK and returns without
blocking, turning the re-entry into unbounded recursion and a stack overflo=
w.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214171845.1526=
76-1-irogers@google.com?part=3D5

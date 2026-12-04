Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796348678;
	b=ZqCvoKsDdp2lv2iuUgsC5syrWxYeOIyQT58qi8PqH8x17u0be2vvVaq3dZtYxYsEFZ9o
	 SAzsPFWbygyvwUw/I8Jv71zGRAXclRqwkbBlPTByD2yex/eMENdCaq47B2DLfhHgKVnxt
	 ECre98eYzzSpp9x7FFPEQz66mUjKoCeFjJS0TLVI0Qadngavk4IQpMDQyHFKBDfZ67ytq
	 7WH3y+lqyDawU8IXXSx7wCNMVFCCs5zyU4SWWR+xv3L85T5L2F85CRe3nydSjjsrQUw9G
	 JR2EkAL+7VswvVPbIgxVc9EFRP682Kas8fUf3ZmNC0rniWFWGa3RJBgv5W3rr+Emz8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796348678;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=P8iXUHxBi9xr4r4XyS6nKqyGCXQTTTUfqt6wjgvg8cc=;
	b=MUKIT5IoILukGxsUL8JMH5ukEoVO+B1DhjBBS/AVHIpegGlay/ufaoWjK9sdwvRgzjAp
	 7af1uPSl483irTWl6/MMNEloPAgWG1MiuKXMfE8zF4kcZOWarF3Hb8nowVCm8U1OikwG4
	 YB4BxU6GF5MD4ea1lrAVCP2Q1Sd+Lk//qJE5eWhwYfNowfjw4WX/mY6+LjAgmGfXdY6Vc
	 c9KShLhSs36u9e6KWnnGW9UbimGuMWUptjI2bOi2CH31k1SFnxThNI3HZoKSb8dW84mhz
	 KeNT2sLa9BuYXtdLrkifG1XSKy57YpLzDCm2R2CqN6SxjPUgHFcT5GRzA0ZeGlWPpmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IpcgkY6v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 470AC606A322
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 01:44:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IpcgkY6v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10A521F000C2;
	Fri,  4 Dec 2026 01:44:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796348678;
	bh=P8iXUHxBi9xr4r4XyS6nKqyGCXQTTTUfqt6wjgvg8cc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IpcgkY6vzeAkQcUQPSAH43oPoQiX+kBaZt2OiY1rJ5lPDPgGithG0fzeINx+CUFN+
	 A6XIqL8vP5FX3pOZbZKLiykeQGQWWVRNORW4QkPlBkSuc0a4QSYyF90MQo+4HDPvMH
	 smLmky/1g+3LUw7LyTAXRJ2S18tAzGToudUgwZSih3rwsMmHLXkuPLeZVgsiKFHnOh
	 Rv3rhx45E9o/WAZ6fGBaRRqdR4HXJ2SpVw9gluMmLjCUhAOa6jlFrhL3ADNpZG3mzt
	 0q/5RzBMXKagtrCFMyrqJom3zvlXv06ehv2Ty4xfcqGWh8Fn33lBQCoM63wU/y42NS
	 MyYgbEMJ43JWg==
Message-ID: <sashiko-outbox-248911@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] libperf evlist: Update group leader and nr_members
 in perf_evlist__remove()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261204011714.1956940-1-irogers@google.com>
References: <20261204011714.1956940-1-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 01:44:37 +0000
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
- [Low] libperf: perf_evlist__remove() scans entire evlist for
  standalone evsels
--

commit 2bf6866efb2591eccbf187af174233ca7d922f08
Author: Ian Rogers <irogers@google.com>

libperf evlist: Update group leader and nr_members in perf_evlist__remove()

This commit updates perf_evlist__remove() to dissolve a group when its
leader is removed, decrement leader->nr_members when a member is removed,
and reset the removed evsel's leader and nr_members fields, along with
adding unit tests in tools/lib/perf/tests/test-evlist.c.

> diff --git a/tools/lib/perf/evlist.c b/tools/lib/perf/evlist.c
> index c1c5b0684eedb..1baa6691d7b63 100644
> --- a/tools/lib/perf/evlist.c
> +++ b/tools/lib/perf/evlist.c
> @@ -188,8 +188,24 @@ void perf_evlist__add(struct perf_evlist *evlist,
>  void perf_evlist__remove(struct perf_evlist *evlist,
>  			 struct perf_evsel *evsel)
>  {
> +	struct perf_evsel *pos;
> +
>  	list_del_init(&evsel->node);
>  	evlist->nr_entries -=3D 1;
> +
> +	if (evsel->leader =3D=3D evsel) {
> +		perf_evlist__for_each_evsel(evlist, pos) {
> +			if (pos->leader =3D=3D evsel) {
> +				pos->leader =3D pos;
> +				pos->nr_members =3D 0;
> +			}
> +		}

[Severity: Low]
Should this check evsel->nr_members > 1 before scanning the evlist?

perf_evsel__init() sets evsel->leader =3D evsel, so standalone evsels always
enter this branch and trigger an O(N) list scan instead of O(1).  In loops
that remove many standalone events, such as record__open() removing
skippable events, this regresses removal from O(N) to O(N^2).

Guarding the scan with evsel->leader =3D=3D evsel && evsel->nr_members > 1,
matching perf_evlist__nr_groups(), keeps standalone removals O(1) while
still dissolving multi-member groups.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204011714.1956=
940-1-irogers@google.com?part=3D1

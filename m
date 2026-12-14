Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273644;
	b=YgX1yV5w+pf7Us2DnYBqOANdmu3lpgBwZ0kYarOliZLVfh/Wd6YPBJg5LIQFk5swt06o
	 3qm94YYnVdxjknz1OL4/rwqNT156TT7bU9gzEFNBO3NisCVc6Hpf2OrQ6DrF71RE1LrcY
	 coaItf+ORdpXnK5xi2lO1rmCxsaHEXG/OftATp3s8/gAuDbFe3Asb7/659m9IsxvVDOR9
	 WtLxTnGt8gapSY+yodkFs3mBKxNmCuaylvAH/mHMzoZypjLeI5RdktskPBHoDgHD0TJzG
	 fS+vX3Qy17J2apKJff4mfrz6e7LCzHd15tnLYcR/JvtuAZ4mn5OlB7qD94kSh7O5iqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273644;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Xms8jmDgcDxCratWCMgmCuybJNf6mPAnMqwzTqhj+6M=;
	b=5f4CWofk5Sh90jfIEOtuSRt+hk9ICzEy9Hi8Yx+ffcnI2oKBGKnRuU7RLsZZfyd8TJCA
	 EEBleckO2ulV20evTJLevVfPfM96XH+oKRiezBrYqzS7K8vHfkT6JlWqiMaYu4gmUP1tG
	 +pRRFGPgClENuTa2a85IHnKkf2Gs9q62pcJhGSIv3J4xDbben95RiX3YnZhwuyCytvccN
	 Zg1Jigus34GdQbLrs6NVjH55wPrBg6D0Cpkh+ha8YhXuBtjILb37hL6uIxYE/5VO9omQa
	 ck8vU7HUjcPOB6niGoQbXhSjsDv53enrsFXkYqQdJwUs3DYgO4yO0/U8kJffd0KT5mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mLMkzhvZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FAC2606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 18:40:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mLMkzhvZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3840B1F00936;
	Mon, 14 Dec 2026 18:40:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273644;
	bh=Xms8jmDgcDxCratWCMgmCuybJNf6mPAnMqwzTqhj+6M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mLMkzhvZhanfX9VM0OiL2las4DTi8yLAqbsEeJctC+Qqx9Q3Vcdfa9uhF92ohV0GA
	 e4PpqbaxS+dfm9BvR6UsiRLsIHx69CbzToTKpw3bzohen2NQuQAeanEEPdz60wTaiY
	 0GC5T1wIx14zXKlILodDAlPDjfrINIctovtIpL3ekz3DBIDQxmjoRx5wWDp5Suii2L
	 jasB38PjDdcuDwlzLeZtPL88+7VlAdNYbXZhNmdOLOHSCd7NVFXS+eZAFE9RahPDzk
	 D+p5T//WJLEpkj+jhsVeysHZrc1gtPz1silxzSoKSHf4Sf/0lH065VrAoR4qhXufUt
	 gebXvoTabKTrg==
Message-ID: <sashiko-outbox-269272@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 09/15] perf test symbols: Add symbol and DSO
 shrinking tests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214182919.602130-10-irogers@google.com>
References: <20261214182919.602130-1-irogers@google.com>
 <20261214182919.602130-10-irogers@google.com>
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
Date: Mon, 14 Dec 2026 18:40:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf test: test_dso_shrink_and_reload() omits DSO data cache and
  fd checks
--

commit 92261a34ebd15a77ff1c83fe9e30c1d21f366566
Author: Ian Rogers <irogers@google.com>

perf test symbols: Add symbol and DSO shrinking tests

This commit adds unit tests to tools/perf/tests/symbols.c for symbol table
shrinking, DSO shrinking, and unreferenced DSO eviction, including reload
with lazy symbol loading enabled.

> diff --git a/tools/perf/tests/symbols.c b/tools/perf/tests/symbols.c
> index dfda71fc8a70f..2b28851f0aeb8 100644
> --- a/tools/perf/tests/symbols.c
> +++ b/tools/perf/tests/symbols.c

[ ... ]

> @@ -182,6 +193,511 @@ static int process_subdivided_dso(struct machine *m=
achine, struct dso *dso)

[ ... ]

> +static int test_dso_shrink_and_reload(struct test_info *ti, char *filena=
me, struct map **map_p)
> +	__context_unsafe(/* single-threaded white-box test */)
> +{

[ ... ]

> +	dso__sort_by_name(dso);
> +	if (!syms->symbols_by_name || syms->cnt < 2) {
> +		free(args.second_name);
> +		return TEST_FAIL;
> +	}
> +	{
> +		size_t idx =3D 0;
> +		struct symbol *expected_next =3D syms->symbols_by_name[1];
> +		u8 hdr_byte =3D 0;
> +
> +		/* Populate dso data fd and cache so dso__shrink() reclaims them too. =
*/
> +		(void)dso__data_read_offset(dso, ti->machine, 0, &hdr_byte, 1);
> +
> +		if (dso__shrink(dso) =3D=3D 0 || syms->cnt !=3D initial_cnt ||
> +		    syms->symbols_by_name !=3D NULL || dso__data(dso)->fd >=3D 0) {

[Severity: Low]
Does test_dso_shrink_and_reload() actually verify that dso__shrink() reclai=
ms
open DSO data fds and cached pages?

dso__data_read_offset() has its return value ignored, and neither
dso__data(dso)->fd >=3D 0 nor !RB_EMPTY_ROOT(&dso__data(dso)->cache) is che=
cked
before calling dso__shrink(dso).  After dso__shrink(dso),
RB_EMPTY_ROOT(&dso__data(dso)->cache) is not checked either.

Because dso__sort_by_name(dso) already populated syms->symbols_by_name,
dso__shrink() still returns non-zero if dso__data_read_offset() fails or
dso__data(dso)->cache is not freed.  Checking the read return value, the
pre-shrink fd/cache state, and post-shrink cache emptiness would catch this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214182919.6021=
30-1-irogers@google.com?part=3D9

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797306906;
	b=S+iSEuKuzu9qCQNRDs+wv7A5NI8laR+GMtGr9yCXZWRHSWFfYGRbsIY6QEaxVnMzA309
	 jeVMSb4PNU9pMRoIuRXrWl+t+q5a4RPZhy02+X6BasL60vQ9MGRKtziFnmvITT8GqcxsV
	 crD01Vjur+HqIpTOi08Dg+QX4ON1Pq9p+hgymcsnhQ9b1y3bAwDH0olk5ut9yM/j+1AZ0
	 cj87zKqsZdHSA8mICsPXEtqLBTLEfdg6AGU8oVNo7ouJTlskN1cYUeh/1coKjbRQKjMXa
	 rH1U5+zQPUZY+qIVI70XpPpH9HgKqnLFxn413m3NqpeDyuIXfbuK+n+rAukHS4ECmOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797306906;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KLu71T/lQw81Aqrmcg0zOFGGF/z5N6jIzCqqw3bhQ5s=;
	b=BhoVkjEWPxdRut034R3DxV2+9c3BMwlBDIABjR72jYuf6JegFUTwEbHP3KQ+nMVraxwz
	 KLTyUIXtL3kso3G5L9MpCNlVEQNOJ1j/15tEJCFEazlaf5HPRs3CFI54/nKaGmaqcREaR
	 2bOBQ6BfSwbHzbhaLWEltv9DNS4okIHLDLzExO4w7fWH4kGeSFguYWSzOkydplU6piawb
	 /C10ODqViXvC65tUYsp6+r5xVwCSn57H57YE3aU5N/+JjQBTVz1SDUxD0u9jdaJ864aR7
	 Sd3yShmZWHiF+W6zZ4k05q4okizEKf1B9ZeZhDrwA2B22qzAy+9vDq9ulBoPDLDZjRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HP2N0NGv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1130606A31D
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 03:55:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HP2N0NGv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E7E31F00936;
	Tue, 15 Dec 2026 03:55:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797306906;
	bh=KLu71T/lQw81Aqrmcg0zOFGGF/z5N6jIzCqqw3bhQ5s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HP2N0NGv9ZKhatdkmxVxn0NsvtDjssLq7Zxs3Y40a0/CH8FZWzl5bHYAsqzjQECrK
	 WkegQcEqhsY9zcTZpAmYr6HtqqmLjUhBAtSAoNzKy59+120hePd6cXnk60Ig49vTG3
	 9+rVoDQbAhdL1ssXX/9P21xRN3qMt5xl8AbVrhn1hurBrW2OQSf+XBTN/LLO14Yqew
	 vo8cXDb8UalAOjvlocOgSTU4yyTUuH0NJMxEaTSEtZ13S09QbY6lR4ZrDcvSeo0fpz
	 Af78gpoUjIqeslQScstZIS+oW2j8YArBO7TrQA6PRwPxzaluQDDmstTij3oeKGO/Wd
	 aVmFv7W095haw==
Message-ID: <sashiko-outbox-269962@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf/x86/intel/pt: Fix ToPA output offset for unaligned
 regions
Reply-To: sashiko-reviews@lists.linux.dev
To: "ZhengYuan Huang" <gality369@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261215034551.2570984-1-gality369@gmail.com>
References: <20261215034551.2570984-1-gality369@gmail.com>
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
Date: Tue, 15 Dec 2026 03:55:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf/x86/intel/pt: O(cur_idx) scan regression in
  pt_buffer_reset_offsets()
--

commit fac09a5fa57d9068ca300b02b103ea8f69f8d998
Author: ZhengYuan Huang <gality369@gmail.com>

perf/x86/intel/pt: Fix ToPA output offset for unaligned regions

This commit extracts a pt_buffer_region_start() helper from pt_update_head()
and uses it in pt_buffer_reset_offsets() to compute buf->output_off relative
to the current ToPA region's start offset rather than masking head by the
region size.

> diff --git a/arch/x86/events/intel/pt.c b/arch/x86/events/intel/pt.c
> index 5754cd4055628..9b82183eb0ec0 100644
> --- a/arch/x86/events/intel/pt.c
> +++ b/arch/x86/events/intel/pt.c
> @@ -869,6 +869,28 @@ static void pt_buffer_advance(struct pt_buffer *buf)
>  	}
>  }
> =20
> +/**
> + * pt_buffer_region_start() - obtain current output region's offset in b=
uffer
> + * @buf:	PT buffer.
> + *
> + * Output regions are the chunks the AUX buffer was allocated in, and th=
ose
> + * can be of different sizes, so a region does not necessarily start at a
> + * multiple of its own size.
> + */
> +static u64 pt_buffer_region_start(struct pt_buffer *buf)
> +{
> +	u64 topa_idx, start;
> +
> +	/* offset of the first region in this table from the beginning of buf */
> +	start =3D buf->cur->offset;
> +
> +	/* offset of the current output region within this table */
> +	for (topa_idx =3D 0; topa_idx < buf->cur_idx; topa_idx++)
> +		start +=3D TOPA_ENTRY_SIZE(buf->cur, topa_idx);
> +
> +	return start;
> +}
> +

[ ... ]

> @@ -1211,7 +1228,12 @@ static void pt_buffer_reset_offsets(struct pt_buff=
er *buf, unsigned long head)
>  		cur_tp =3D topa_entry_to_page(te);
>  		buf->cur =3D &cur_tp->topa;
>  		buf->cur_idx =3D te - TOPA_ENTRY(buf->cur, 0);
> -		buf->output_off =3D head & (pt_buffer_region_size(buf) - 1);
> +		/*
> +		 * Not head & (region size - 1): the region need not start at a
> +		 * multiple of its size, see pt_buffer_region_start().
> +		 */
> +		buf->output_off =3D (head & ((buf->nr_pages << PAGE_SHIFT) - 1)) -
> +				  pt_buffer_region_start(buf);
>  	} else {
>  		buf->output_off =3D head;
>  	}

[Severity: Medium]
Does calling pt_buffer_region_start() here introduce an O(cur_idx) scan
regression on the pt_event_start() and intel_pt_interrupt() hot paths?

Previously, pt_buffer_reset_offsets() computed buf->output_off in O(1) after
pt_topa_entry_for_page() located the entry via topa->z_count.  With this
change, pt_buffer_region_start() unconditionally loops from 0 to cur_idx - 1
(up to 505 entries across a ToPA page on x86_64) on every sched-in and PMI.

This defeats the z_count fast path on uniform tables and repeats work that
pt_topa_entry_for_page() already performed on fragmented tables.

Using buf->cur->z_count to skip the uniform prefix in
pt_buffer_region_start(), or returning the region's start page from
pt_topa_entry_for_page(), would keep uniform tables O(1) and avoid the
redundant scan.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215034551.2570=
984-1-gality369@gmail.com?part=3D1

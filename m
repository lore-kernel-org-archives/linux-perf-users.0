Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797194826;
	b=kVdp9KD5OfUPcUhPr3x0ihH2HspQ4sH8g/VXKV9f6ujcX6ZbfWnQg584pXQatiw+1ORk
	 mBNRBftAvf9o93JHeFEc94LLVZtzitxLBP6A3wyi2ij//kgFFM4fZYJh0s3+fa5a4iGeJ
	 6HFjx4ckOB+afMDH15UDm4kWQf4CKpFDci+GiWsCY2VQchMNWk5vaGcJ5HRJNP9E5GzWr
	 HH0rpdJriTsxK8Ag5ZFeEsigrM5uNSBqGvu61H8KQkMKxAKG7pnbYWDwaDQgKGsx7QJ98
	 FEvGEpd7mf0zgjlVfBj3PqJLvVn4wbyYUWuBNSXqCTgyG3+xf6lW+oTyRCDq5NZj2MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797194826;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/eci/GijWna8XBMsx5NlPwIn51usUVi4N1de7p51nUs=;
	b=nV/VyoMnXKwbCrRWdlEF54EZzTDMxrLdM3WdIRsAA9tqzegMS5AjsxSpzQHp+QU19mWE
	 TdJC66m94nYLhUu/j7YjuTkdqL5FOTUGPF3/RpAHOTAZFprsw/XOQgVaxMTlSTRZKWoCd
	 oNAhcluntV5mikedAciQx/OFsABdA9NQOa7u5tjhEonsi+jfdhSkmgaSLSG3f79whB388
	 J8i1/+3yz0MzF2QBNRS2qkztAc/VsEq/1VAtylxJBpnoBYe/Y34MEwQSuxyBL9KuTFFiG
	 oMNIwTD5bsnehPkG8baSIx3Z+VU158Y9rHTRCzZXvONRAqD24AGnAOm7UKV73nzLqTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NwLhbVhB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1679606A31D
	for <linux-perf-users@vger.kernel.org>; Sun, 13 Dec 2026 20:47:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NwLhbVhB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B6651F01562;
	Sun, 13 Dec 2026 20:47:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797194826;
	bh=/eci/GijWna8XBMsx5NlPwIn51usUVi4N1de7p51nUs=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=NwLhbVhBVqTDHSyjPfIoo8OyjIcAg9UPXpat+Y7X1QZDANpKtIkl7ccyVTA/i17zC
	 JQC6VV2VNWYTQCRZPN1NBk6B3T2p+uXD1Wb2L3Qs9smUutOrkosz6Jn7C7zssDOg4e
	 /ZJO8eWN2BJ5DGw1It9YcJKfLQ+xNiy737TBSsVMVILlrpTiW6kwVPn8kUyKuTOl5x
	 s9fXy95HDzAUJEnv1No6uoX3HZYAcNoFmmkQRNL85MGBwZhPZcJMHV57zNyZG/4K7j
	 IzbrRTQ+DyQ+WehJ+ckHCOSe+CRxksGWj87kguQFCmDL0sVTyNy7S04DiQEHD3ncVj
	 Y4JRP5oLQM/xg==
Message-ID: <sashiko-outbox-267243@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 3/8] perf annotate: Pass the annotated map_symbol to
 the data type resolution
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaldo Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261213203354.18620-4-acme@kernel.org>
References: <20261213203354.18620-1-acme@kernel.org>
 <20261213203354.18620-4-acme@kernel.org>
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
Date: Sun, 13 Dec 2026 20:47:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf annotate: wrong host/guest cpumode in map_symbol__cpumode()
--

commit b78802907ad2e915aa25994949e92764a536d00b
Author: Arnaldo Carvalho de Melo <acme@kernel.org>

perf annotate: Pass the annotated map_symbol to the data type resolution

This commit passes the annotated map_symbol through annotation_print_data
into __hist_entry__get_data_type() and symbol__annotate_fprintf2(), so data
type resolution uses the printed symbol's map, thread, and derived cpumode
instead of he->ms.

Link: https://lore.kernel.org/r/sashiko-outbox-251559@kernel.org

> diff --git a/tools/perf/util/annotate.c b/tools/perf/util/annotate.c
> index 0ae9b2a41e446..60ce28971484b 100644
> --- a/tools/perf/util/annotate.c
> +++ b/tools/perf/util/annotate.c

[ ... ]

> @@ -2991,18 +2996,37 @@ void debuginfo_cache__delete(void)
>  	di_cache.dbg =3D NULL;
>  }
> =20
> +/*
> + * The privilege domain of the annotated symbol, not of the hist entry: a
> + * kernel frame reached from a user entry must look up globals, zero-bas=
ed
> + * per-CPU ones in particular, through the kernel maps.
> + */
> +static u8 map_symbol__cpumode(struct map_symbol *ms, u8 he_cpumode)
> +{
> +	bool guest =3D he_cpumode =3D=3D PERF_RECORD_MISC_GUEST_KERNEL ||
> +		     he_cpumode =3D=3D PERF_RECORD_MISC_GUEST_USER;
> +
> +	if (dso__kernel(map__dso(ms->map)))
> +		return guest ? PERF_RECORD_MISC_GUEST_KERNEL : PERF_RECORD_MISC_KERNEL;
> +	return guest ? PERF_RECORD_MISC_GUEST_USER : PERF_RECORD_MISC_USER;
> +}

[Severity: Low]
Can map_symbol__cpumode() return the wrong host or guest cpumode for kernel
symbols?

dso__kernel() returns enum dso_space_type, which already distinguishes
DSO_SPACE__KERNEL from DSO_SPACE__KERNEL_GUEST.  Deriving host versus guest
from he_cpumode instead misclassifies a host kernel callchain frame reached
from a guest hist entry as PERF_RECORD_MISC_GUEST_KERNEL.

Downstream, get_global_var_info() passes dloc->cpumode to thread__find_map(=
),
which returns NULL when the mode disagrees with perf_host or perf_guest,
silently dropping global variable type info under --code-with-type.

Mapping DSO_SPACE__KERNEL to PERF_RECORD_MISC_KERNEL and
DSO_SPACE__KERNEL_GUEST to PERF_RECORD_MISC_GUEST_KERNEL directly, using
he_cpumode only for DSO_SPACE__USER, would preserve the symbol's domain.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213203354.1862=
0-1-acme@kernel.org?part=3D3

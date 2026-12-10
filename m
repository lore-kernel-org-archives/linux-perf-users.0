Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889890;
	b=s7t3IZvfqrBMFELY8U3PzxNtyRu/zFZfMZCE88xIe2n3I3dHmQ3Go8Af6s0eH/RQo+se
	 q/Cc/hHJXfyDPJXRgW85LDs1c7XuEsewaJ+tcaCrMxA8gjRE1qSarG8drXsSMzRRmF18S
	 PyeozklUZV+yWIIM2S7HDpfRxSRnBK8NQPkBQ7I/mlaMkkbL7JRog20a7Lp226T1Bfkr5
	 NbZRd9Lg6VmXRUGBFyrGYFO6Iw7n35DYRBJYLYhDQ9YaobLpHfJWm4G0McnfqkPQWoVzk
	 sDmWxMrxoRzbAawbiuss/v29jKEJrYq5ppi5LTNiRdFUR9suaQ47+XjHuS9t4DHaMQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889890;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jYX7sKiJM5ppvQwZhxzcKWgKSLyhp1Iiw9rmc+wLNgQ=;
	b=p+YdZI/Odmq+kCh6ojuHXRYD2rkXt34ZGDclyd9cpj700KtOGoAg0s7TZlTJqv6MW86C
	 UHX/J0eY4d0ruUucOQtGrXU5l4bqaD/uBl17LinT9vGHq+7tPjxkmiuNMZuZBDfrupeBB
	 Wx0TLNLNdKliDjWrMXMFMSGimM/Bc3wbvegeyh6qfKKahpET1I2/0NhhEzWFleag8WU1x
	 MZwTQ/cVGN8ntoZ9Zs9nDQEWk878+pmvaYDd+FJNvNnoaDeGdwSyLHCT7pRVhUeONa+jv
	 uqwmLO6VlrWLg7dbZKSAux+zCM9oiZQ8P0Cius64qZEkH3z9p5Hhtf7if6C9k+cGRpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gsGUmOy9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 996DD606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 08:04:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gsGUmOy9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33E2E1F0092B;
	Thu, 10 Dec 2026 08:04:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796889890;
	bh=jYX7sKiJM5ppvQwZhxzcKWgKSLyhp1Iiw9rmc+wLNgQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gsGUmOy9b9Dqou4SNnd1zsmHB635QFEyeT46Elta+VTjVGloHmC21qhBY1x3qm92u
	 S0+0YaDVThnygSSpojsKT+Sc36fS8rmXtVVaH4I6QnCWq7a08U1W9GcU52XQUPvkUZ
	 gZqZT4pKovWlV3pSLVBcHlEX1I+1rOst6LUd4bhxNkYj47/g9lCDnGQh5AmrPkdlIh
	 zL5Vzir+E4ne7UuS14Re26RHQ1dc5J4Vdrq8gKCRR3ybZ6N17EdHJDb0rHZZ8olxvK
	 4BwJ0vJ4YqhONAkdmIzHJOvr/KfvnEucN+7YEdeo/vIAA9fp/nSnwlKN/I6hWY8LAj
	 9XBpo+z7NNGsA==
Message-ID: <sashiko-outbox-260467@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 18/26] perf dso: Reuse resolved binary_type in unwind
 and intel-pt
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namhyung Kim" <namhyung@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261210074926.84472-19-namhyung@kernel.org>
References: <20261210074926.84472-1-namhyung@kernel.org>
 <20261210074926.84472-19-namhyung@kernel.org>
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
Date: Thu, 10 Dec 2026 08:04:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf dso: Commit message contradicts lockless fast path and u8
  binary_type
--

commit 80fd518047f595d638ef154b06872d584710ce9a
Author: Namhyung Kim <namhyung@kernel.org>

perf dso: Reuse resolved binary_type in unwind and intel-pt

This commit resolves binary_type once in __libunwind__find_proc_info()
and passes it to its helpers, and switches intel_pt_cache_size() from
dso__find_binary_type() to dso__binary_type().

> In __libunwind__find_proc_info(), resolve binary_type once via
> dso__find_binary_type() and pass it to read_unwind_spec_eh_frame(),
> unwind_spec_ehframe(), and read_unwind_spec_debug_frame() instead of
> calling dso__find_binary_type() repeatedly or reading binary_type
> locklessly from bitfields.
>
> In intel_pt_cache_size(), intel_pt_cache_add() runs after map__load()
> and dso__find_binary_type() have resolved binary_type, so use the
> lockless dso__binary_type() accessor directly instead of
> dso__find_binary_type() which requires locking.

[ ... ]

> diff --git a/tools/perf/util/intel-pt.c b/tools/perf/util/intel-pt.c
> index a7da72f795637..44ab9eb7e489b 100644
> --- a/tools/perf/util/intel-pt.c
> +++ b/tools/perf/util/intel-pt.c
> @@ -585,7 +585,8 @@ static unsigned int intel_pt_cache_size(struct dso *d=
so,
>  {
>  	off_t size;
> =20
> -	size =3D dso__data_size(dso, machine, dso__find_binary_type(dso));
> +	/* intel_pt_cache_add() runs after map__load() and dso__find_binary_typ=
e(). */
> +	size =3D dso__data_size(dso, machine, dso__binary_type(dso));
>  	size /=3D intel_pt_cache_divisor();
>  	if (size < 1000)
>  		return 10;

[Severity: Low]
Is the commit message accurate about bitfields and locking, and is the
change in intel_pt_cache_size() needed?

Earlier in this series, commit "perf dso: Add lockless fast path in
dso__find_binary_type()" moved binary_type out of the bitfield block in
struct dso into a standalone u8 field and made dso__find_binary_type()
return dso__binary_type() locklessly once bintype_searched is set.

In addition, unwind-libunwind.c previously called dso__find_binary_type()
rather than reading bitfields directly.

Because dso__find_binary_type() is already lockless once resolved,
switching intel_pt_cache_size() to raw dso__binary_type() avoids no
locking.  Instead, it adds an unenforced ordering precondition across
intel_pt_walk_next_insn() -> ... -> intel_pt_cache_size().

A future caller reaching intel_pt_cache_add() or intel_pt_cache() before
resolving binary_type would silently pass DSO_BINARY_TYPE__NOT_FOUND to
dso__data_size().

Keeping dso__find_binary_type() in intel_pt_cache_size() (or passing the
resolved type from intel_pt_walk_next_insn()) and dropping the stale
bitfield and locking claims from the commit message would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210074926.8447=
2-1-namhyung@kernel.org?part=3D18

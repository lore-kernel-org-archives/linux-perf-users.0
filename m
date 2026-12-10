Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920823;
	b=pm0GyMHW7MgGAIk7pfdaowvlrgOf23jbRXtSR4pJ1U5VMIlraEmLwJdwC9cw32d7WcQL
	 ferSa1tEO4AwemIEPC8aCn2Pq0sUcUJ+gevuG9jzVI0mlAiRbc6dJH92XLtzQt7iu6aeu
	 ngRB6jcBHeiP/8Nkny8RQu4Db+a+nnTUlRLvvANlGNsSSRhqUP9k3898kvYvObnmEszt1
	 LB2fCLLx94Z/zCCX51q1iaaM4G3GzPDLUKUsJ8VV7wzUZtL4hxVx/is7+6t7rFVieNnee
	 HeWajqbKBmIHvpj1Q8BLJhmxjUo0C58P/FhPOUYwAbqJ0c4eKCjqdvwd707SxetXo0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920823;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hIN9FpToJNSjMaFDjRcPp6EQa3rPRZBibggtUzHXeLA=;
	b=y3XXQuZbYeGnUl7DsDxlE8l4XfPOj5k04i0vy+KXKj6HfsaiGp2DxUEzWNE2Bs/UzvGg
	 TXPih+Nal5lGoSnPyWUaJ8Uqjn5vMyxphnYCx/mC1VOXkYCAxv+Us9134Hif1705nY9fY
	 p1at241CsUYT3S+FqLuMPJ05F9skTEup21252tg02sBSmszHRWbd/1h0oucgNfXJBlM08
	 weL1Yr29HA0vH8Y4VsYaq1VivYDz4yz9GV6Xg20SfPZtDYxVuCZ+/sqqwqdx5Eyy44Ccu
	 69N5tTUg0BAWspsRMirXIb+3iTs67ofBe4xf627sm6aOpzPvM/zMRYclaoET5mjhIhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c1CH4oeG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71BBF606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 16:40:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c1CH4oeG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 399951F00A04;
	Thu, 10 Dec 2026 16:40:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920823;
	bh=hIN9FpToJNSjMaFDjRcPp6EQa3rPRZBibggtUzHXeLA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c1CH4oeGFLDRdkFATKoioJajBv+YVKROJhyCnpYF95Mpy7yLkrr4AvnGTYpLvIX+E
	 YYSuzinr0gT3fMrPdkhuEMD2x6KxaVH8ET1KcoQll001XHxL+myxO0KGKqT10JMGUS
	 MlHc9YflKQ/uVaWrRXjTR4ngswGSBaLSS4wLzevTr15kTltr2uGVmPPB6/KjLgphkq
	 e0u9IKdL4aBuBbF5aA2o6vGqvYrkVqvkYAclejcg6pJ0cdioiu1mpmtN3TOy5g3sJ0
	 qiCciHC+5SKWV/2iLI5Y8pEErexyXN8s3aIa6S6MrgeI5JNWCCbzLNAYlPXqSRV+m+
	 QvmpB8Kh5pAMw==
Message-ID: <sashiko-outbox-261624@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 06/35] perf cs-etm: Don't read past the end of the
 map
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261210-james-coresight-jit-v2-6-981dc795deb0@linaro.org>
References: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
 <20261210-james-coresight-jit-v2-6-981dc795deb0@linaro.org>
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
Date: Thu, 10 Dec 2026 16:40:22 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf cs-etm: map__end() subtraction in __cs_etm__mem_access()
  can underflow
- [Low] perf cs-etm: Fixes trailer cites c9a01a11dfe6 instead of
  20d9c478b01a
--

commit 3e2213b2546581b06e5ab207f8f5a8403a055742
Author: James Clark <james.clark@linaro.org>

> perf cs-etm: Don't read past the end of the map
>
> OpenCSD caches instruction memory one page size at a time. Perf reads
> this requested size from the file on disk without limiting it to the end
> of the map, so the page can contain ELF metadata from the file that
> wasn't mapped. If a subsequent read for a different .so file falls into
> this range, then it won't be decoded properly.
>
> Fix it by clamping the read size to the end of the map. Now when OpenCSD
> requests an address outside of that range, Perf will load the next .so
> file rather than OpenCSD using the mis-cached data.
>
> Fixes: c9a01a11dfe6 ("perf tools: Add support for decoding CoreSight trac=
e data")
> Signed-off-by: James Clark <james.clark@linaro.org>

[Severity: Low]
Should the Fixes tag cite 20d9c478b01a ("pert tools: Add queue management
functionality") instead?  The cited commit only modified
tools/perf/util/cs-etm-decoder/cs-etm-decoder.c and did not add
cs_etm__mem_access() or its unclamped dso__data_read_offset() call.

> diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
> index 0bc54c281ad4f..0cc525e88b06f 100644
> --- a/tools/perf/util/cs-etm.c
> +++ b/tools/perf/util/cs-etm.c
> @@ -1215,6 +1215,12 @@ static u32 __cs_etm__mem_access(struct cs_etm_queu=
e *etmq,
> =20
>  	map__load(al.map);
> =20
> +	/*
> +	 * Clamp to the map size to avoid putting unmapped ELF file data from
> +	 * the .so into OpenCSD's cache as map data.
> +	 */
> +	size =3D min_t(u64, size, map__end(al.map) - address);
> +
>  	len =3D dso__data_read_offset(dso, maps__machine(thread__maps(thread)),
>  				    offset, buffer, size);

[Severity: Medium]
Can map__end(al.map) - address underflow here?

On the first kernel lookup, thread__find_map() matches the unloaded
vmlinux_map spanning the initial kernel range.  map__load(al.map) then
shrinks vmlinux_map in place while splitting other sections into separate
maps (for instance, remap_kernel_cb() shrinks it to .text).

Because al.map is not re-resolved after map__load(), a first kernel
address past the shrunk end (such as in .init.text) underflows u64 and
silently defeats the clamp.  If address equals map__end(al.map), size
becomes 0 and dso__data_read_offset() returns 0, hitting the error path.

Re-resolving al.map after map__load() or verifying address <
map__end(al.map) before subtracting would avoid using stale map bounds.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-james-core=
sight-jit-v2-0-981dc795deb0@linaro.org?part=3D6

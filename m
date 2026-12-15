Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797294188;
	b=gfhz/RxVS3LZUP7UEsSYoHqMuZzvyk1X6DESPU6FzWvhTgnUzCv5v3Vr1tSjoptS1yZ1
	 fOiOoAtdmmvLnr5RbzVUSFCuHOQTa+R0/tvzm/cZS0HF9zeh7SMa6WFmCeDFvxEFVowaG
	 ho1gy9qkh8D4ZmQr44Vm/CWcMvUM4uluXi8HocGM3HbczG64Jd7h21TUL996atn1rTlLs
	 +zDTpA70zGNagtCm9jiZnV3h9IJiMvia9plNkeMoKBPCeodNaG+EHbUI112c18+R/z8H7
	 Fawn1BsHb+OFhx7bCpAnC9iR/xb8onPJlhokoVBRZeFobe20Wv8ojUwoaTH9Avlehfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797294188;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yRk95A6pIav4EGkHVqNtAaHodu4SzGxuqWBGY95TyuI=;
	b=LFabEuZcyjWxTKsX5Tr917oUFBWEeZQh93x9H2XxObv13oOO734oT/OWE6uEK/5Zh6XB
	 DAlpn2AF9Qonmd2gETfnveg4+zmaNCKE7vWY6gYq6URRFWlbERFNGFZL8lqDc8g10QBXi
	 OcOZnsYrRvCaeyTO4MxRbluOMOphQMgUNYTu1PjPVlTf5MBsgBlj+T1//VHD3PieBNYO5
	 f/Hb7OVGma86QTTemZHuvxA62lb0fdblnrvuukh7Hk6tjv0KS3wvCKWV+pL4oHwpYmGr5
	 sAxcApWc0Zh9Nszp5Dd+3p2YtJ0C4479otk/2jnMzZ8L0krvQ/yq5bOBjCR7LvioYEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ByJipUeR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40BF5606A31D
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 00:23:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ByJipUeR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09C271F00936;
	Tue, 15 Dec 2026 00:23:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797294188;
	bh=yRk95A6pIav4EGkHVqNtAaHodu4SzGxuqWBGY95TyuI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ByJipUeRFuCqhleu36ilKcQka7rKVhrJSeBdjthisNowvhYgejzMZG1Gv5T2fR0RL
	 zdSEvLu8kpbGtzciOEeADPj/cnH4vpktmf6CK4YWzuNGXZ7jLjIN+60NUl89vyczAR
	 Og8Td9tDL7O6e982g+0qYUDKyo5sXbwQNAKomfIuAs7Dil559w/bPcpGU7mNBgKCtD
	 LQrBkOgA7JLgW0StBBFQ602gVlKFXkxg+hheAlUjwD0Iq1GwqCtl3vWqZhP6kiolWM
	 jcMACYvbhbKr+GmHKcn+4PjFDY9Nz58GbW/h+SVBf8tPLPunzDAX2VS3z7vT/NyimS
	 BtVxhI3IHUAaQ==
Message-ID: <sashiko-outbox-269700@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 13/16] perf header: Support CPUID matching across all
 architectures
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214234747.2858617-14-irogers@google.com>
References: <20261214234747.2858617-1-irogers@google.com>
 <20261214234747.2858617-14-irogers@google.com>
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
Date: Tue, 15 Dec 2026 00:23:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf: strcmp_powerpc_cpuid_str() masks invalid PVR fields to 16
  bits
--

commit 2858aa2e869e71f66edff04d9bf2971dd8c43542
Author: Ian Rogers <irogers@google.com>

perf header: Support CPUID matching across all architectures

This commit moves the x86 and arm64 strcmp_cpuid_str() implementations
into util/header.c, dispatches CPUID matching by ELF machine, and
converts x86 and PowerPC HEADER_CPUID strings to the mapfile.csv format
before matching.

> diff --git a/tools/perf/util/header.c b/tools/perf/util/header.c
> index effa7f158c766..85b47c387e9da 100644
> --- a/tools/perf/util/header.c
> +++ b/tools/perf/util/header.c

[ ... ]

> @@ -1007,6 +1086,104 @@ int __weak strcmp_cpuid_str(uint16_t e_machine __=
maybe_unused, const char *mapcp

[ ... ]

> +/* Compare PowerPC PVR CPUIDs, matching @cpuid against the regex @mapcpu=
id. */
> +static int strcmp_powerpc_cpuid_str(const char *mapcpuid, const char *cp=
uid)
> +{
> +	unsigned long pvr_ver, pvr_rev;
> +	char norm_buf[32], extra;
> +
> +	/* PowerPC get_cpuid() writes "pvr_ver,pvr_rev" in decimal. */
> +	if (sscanf(cpuid, "%lu,%lu%c", &pvr_ver, &pvr_rev, &extra) =3D=3D 2) {
> +		unsigned long pvr =3D ((pvr_ver & 0xffff) << 16) | (pvr_rev & 0xffff);
> +
> +		snprintf(norm_buf, sizeof(norm_buf), "0x%.8lx", pvr);
> +		cpuid =3D norm_buf;
> +	}
> +	return strcmp_regex_cpuid_str(mapcpuid, cpuid);
> +}

[Severity: Low]
Can this silently mask out-of-range or negative PVR fields into a valid
32-bit PVR?

In C, sscanf() with "%lu" accepts values above 0xffff as well as negative
numbers, and masking with 0xffff truncates the upper bits instead of
rejecting them.  A malformed PERF_CPUID such as "65614,513" or
"-65458,513" then normalizes to "0x004e0201" and falsely matches the
Power9 entry in tools/perf/pmu-events/arch/powerpc/mapfile.csv.

Checking that pvr_ver and pvr_rev are non-negative and at most 0xffff
before formatting norm_buf would avoid aliasing invalid CPUIDs onto valid
PVRs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214234747.2858=
617-1-irogers@google.com?part=3D13

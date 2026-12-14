Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261187;
	b=C9/pn1QcgcZUikCByOQYMAq+wA93x9uvgNZ2GofbPdNMIPKYhs+plnyWyYiT+ZGQGBpA
	 5Q8EwLZsZiy74w4zJFdsErzVknkqmPBKTXto4/Wnr8nXf/TstaUHm7Riv15zxRYFbgpDO
	 GKZHH0vbaPIns/br9lUtTmlLDsouNWwJ/XYxxU8dOA02aqUdNh3BfaaFLqLI6xT4+Zlhx
	 vfv9j3/0WyY98Kwp/UBC5OeOFxBlCdxTGffUk3oDfR9aNBEElvzWwUbneXWnQD39gmHjv
	 n5fIKTEqSZL1j4vPRqOyFbv2F4+nxi5DuzAJFkBvFDJFhsPjfUi5sz+v4F58YN1bPrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261187;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ojnHv9W2CnL5COb3Fk99AB22FI7o/vnOW60CfqrJwtU=;
	b=GzGzA/IkIqAa4InEROd1wzhHwbziwYJAOtoJpLce2S5uqFIBVW+picmbJS0rDWJcPiEn
	 l8PTSAPVjng+zBUB8/39RYpxdU+oPBq74hFnMXMLVPMab+JlhZGZmVACGTZDMk7EVP3uk
	 KJhftAyPuQ0vXszgpd6RGkVH+vImLiNUfYUQhIl5RAPHlwRHi4DS+40VVnzOuYQezAb7O
	 2JCOYf7xesteqpSgg2TaiRn96eui4kHDeZz2bRLtN+t6TH/WakdrHSUK7/FOkaqkl+NZZ
	 sRWH0d2IudqIxVQ0+WZgeZr0KN8sZcC3VXexwMFT/Bd2Fqx0iCUzwBQsLx4Q2IiRH6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EuBkp02e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85960606A32E
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:13:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EuBkp02e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3B7E1F00936;
	Mon, 14 Dec 2026 15:13:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261187;
	bh=ojnHv9W2CnL5COb3Fk99AB22FI7o/vnOW60CfqrJwtU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EuBkp02ekgyD8ArUpo0WYw+o5EFDdF5pUtzf6tPCk5IIu7RGgSBoOFN6wyFMTLBL2
	 LZxqfwscTJ6wO2NBEjUFvFTHM8Jru0u8rdRkQQwB337le1ZsSxbUIm3/ZqlwkNZFg1
	 7kd7XBdL8SKFgzuUO92WF5cg/2A9nJBM7q9Dvqzta98p34wkF7De6wVYqnbiMXiNfx
	 RrqgwTs43l6YIIV7UKmi0ZA7nn7CxQDqhohEICOlbibd8j4V/vE7bY9fApN6rqiGI2
	 nB3siK+XAvKtkRpK0DI7C7ADaMhzQMcrR23UWN/5GppA7ifSN0ma4p/nhcx3fs608D
	 sJnwPiW0n9gpQ==
Message-ID: <sashiko-outbox-268823@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 06/36] perf cs-etm: Don't read past the end of the
 map
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214-james-coresight-jit-v3-6-ded477841da5@linaro.org>
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-6-ded477841da5@linaro.org>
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
Date: Mon, 14 Dec 2026 15:13:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf cs-etm: map__end() subtraction in __cs_etm__mem_access()
  can underflow
--

commit 3b20b70652eaec83a09f4b816dc38c0995bda4b4
Author: James Clark <james.clark@linaro.org>

perf cs-etm: Don't read past the end of the map

This commit clamps the read size in __cs_etm__mem_access() to the end of the
matched map so OpenCSD does not cache unmapped file data past the map
boundary.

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

[Severity: Medium]
Can map__end(al.map) - address underflow here if map__load() shrinks al.map?

On the first kernel lookup, thread__find_map() matches the initial unloaded
vmlinux_map.  When map__load(al.map) runs, kernel symbol loading (such as
remap_kernel_cb() or dso__load_kcore()) shrinks al.map in place to .text or
the _stext segment and splits other sections into separate maps.

Because al.map is not re-resolved after map__load(), an address past the new
map__end(al.map) makes the u64 subtraction underflow and bypasses the clamp,
while an address equal to map__end(al.map) clamps size to 0 and hits the
len <=3D 0 error path after dso__data_read_offset().

Re-resolving al.map after map__load() when address falls outside its bounds
would avoid both cases.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-james-core=
sight-jit-v3-0-ded477841da5@linaro.org?part=3D6

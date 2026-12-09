Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796856155;
	b=h9CqhzcizTcMNN5Y5N8hz+QCVjAW+V9doeL6QYMFRNTgBWDcB+mras9zso7bGR3zS0xt
	 Thtvl87cF+q9GmyDiV9vMdCbGq3EXUMqqnZVnL/bKfM2UJHCjNU8N1DWOZ+S3iuJSzhA3
	 +O80AmGn01PtPjUyw+m8bigcfhuaP2u5aZrGsxTkDqG7vl/L6+nIFmgRugQ6ud3TpYQ6G
	 WKwDs8YCNxaW6Ikl9XBrq+6rwRq3NfuXp8v5LCYT1jrexI7BHbUW/wNLo9KPWwon6qfIP
	 dHrPVl1gfI+jjkry0onsxA4cvEhO8SmMKG08A63dn2mhxbmMzjmEo0yBGrSMMZewV2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796856155;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OKTQnzk/mtvZZXzNB3o+Dal50pDwxFMT+p4yvp9UOUc=;
	b=pUtjzKJKyji9rsc7A5F048OFLSW7Jcn/UMfg91VWn+EKrB0n0TGFSvCIMiVIvITXBzgG
	 c2TuG9iLxjl+W+1+wtopn+fLNwuWvSNm8h2kjhmwCyU49wLunYlQEXCkNiqKfwOk5WoyP
	 Bawei0dUZsFiyjjHn4umPOvLWVgMXJUxCeL1bvwcnou5euXPEVXA16FDU9iTozO9bPnm3
	 gkQGYZ2MYm7gzUIv/NCx2jQLdpsaIEkPpo9HuF7SioZX3aIEMK1VBPasgvk3E68mtooy7
	 2jt6+M4tIsenbGjEDDbBr1XVG0Lg1xA+1wLKheGYZd/oFgMXiqwEEaimakCwXr4eggw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="aQ/xkSga";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BFFC606A31A
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 22:42:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aQ/xkSga
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C0C51F0092B;
	Wed,  9 Dec 2026 22:42:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796856155;
	bh=OKTQnzk/mtvZZXzNB3o+Dal50pDwxFMT+p4yvp9UOUc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aQ/xkSga7ggLytyU7PhCFp06QdJr9QxyO7qBcCdjcK0lQ+4/85ckTq5iH/ESiIm6k
	 XYItzZXZ1uXzCdfXqA2P1WEGDSiYE5DKRTTg8GxpbAsYuQTCVGeBDTwjYDfOVjY6MP
	 5j2phuxgbqeocUsfjhbqCftdnU7NduFuL2Neb2ycMg11gIbva6t8f9y/vJBrA6aWQQ
	 kE7DLq3bDdikPNDRg7txJYInRbZU3lYa27CL5cktqrLpnmPuCVqddahdLxsyKDDdo5
	 oZTJVz3ozXvsaBvU9zdXdWYF1dTl0DAk1OVAt2zNy0tRsg5ulcaGhEcbrI8T9xD+EI
	 bxNB9ICWx93ZA==
Message-ID: <sashiko-outbox-259816@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 7/8] perf tests data: Override injected build ids
 from a list
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaldo Carvalho de Melo" <acme@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261209222838.8086-8-acme@kernel.org>
References: <20261209222838.8086-1-acme@kernel.org>
 <20261209222838.8086-8-acme@kernel.org>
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
Date: Wed, 09 Dec 2026 22:42:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf tests: test_inject_known_build_ids() works around 10-byte
  truncation
--

commit fa32af5769a447e9e945ae73ba5056c3fc52cf73
Author: Arnaldo Carvalho de Melo <acme@redhat.com>

perf tests data: Override injected build ids from a list

This commit adds a shell test to data_pipeline.sh that injects build ids
with --known-build-ids reading a synthetic id from a file and checks that
it replaces the recorded build id.

> diff --git a/tools/perf/tests/shell/data_pipeline.sh b/tools/perf/tests/s=
hell/data_pipeline.sh
> index 7b3494bcdcfb5..bc179a97b1ac2 100755
> --- a/tools/perf/tests/shell/data_pipeline.sh
> +++ b/tools/perf/tests/shell/data_pipeline.sh
> @@ -322,6 +322,55 @@ test_inject_build_ids() {
>  	echo "Inject build ids into a recording [Success]"
>  }
> =20
> +test_inject_known_build_ids() {
> +	echo "Override injected build ids from a list"
> +	local dir=3D"${workdir}/known"
> +	local cache=3D"${dir}/cache"
> +	local data=3D"${dir}/d.data"
> +	local plain=3D"${dir}/plain.data"
> +	local known=3D"${dir}/known.data"
> +	local list=3D"${dir}/build-ids.txt"
> +	# Use a 10 byte id: --known-build-ids truncates longer ids to 10
> +	# bytes (d9f2ecbc5e47fca7 clamps the hex character count against
> +	# the byte array).  Matching it proves the mapping replaced the
> +	# recorded 20 byte build id.
> +	local fake=3D"0123456789abcdef0123"

[Severity: Low]
Should this test exercise a standard 20-byte build id instead of working
around the 10-byte truncation in perf_inject__lookup_known_build_id()?

perf-inject.txt documents --known-build-ids as accepting files generated
by perf buildid-list, which use 16-byte or 20-byte ids.  Hardcoding a
10-byte fake id lets the test pass while standard build ids remain
truncated since commit d9f2ecbc5e47 ("perf dso: Move build_id to dso_id").

Fixing the length clamp in perf_inject__lookup_known_build_id() in a
companion patch and testing a 20-byte id would cover the documented
behavior.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209222838.8086=
-1-acme@kernel.org?part=3D7

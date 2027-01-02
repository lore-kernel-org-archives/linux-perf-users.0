Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798895044;
	b=HJ6L08ImWFhqwjTd/5B8FDP67ToHeg7IjjVCdgBcP3X9fWEyCXdhbV6Lu0SPVWW7yDcx
	 9FHjXqs3sLpTDbOsz9iAY8l0VyZvM9BR64XsqFOUCoxEjV8knwkZljTJa4UAEKih5bYqV
	 fQYzCFEsp3JXkI1bAj0duPw1e9Jb2xU+ft2Q1aqjZB5PYrmO3ept+rB7wL/hFj0feC/l1
	 /oa9FF/adm4XRjCVRAFpOYGI3VFEfA/CR9NCIeXspBq8tJIDeL4eM7q5VnOSplloEWfWU
	 BbJxPc4dvEoAZfTSHcMAvjzE/QFEnT2yKvHCWvcOXTu6Vdu/xJ9PduTnbVY2hhz5bYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798895044;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=d7AoRUtfhAjvULYVsm7biW92c9+5oXBnjby9ZLxAk/c=;
	b=iFfcPbVRiCo48pqRZr76Ww8DI73J86E2Z1ikTRdh7QGbt0yPxZ30GV+Pqsx/qua2YUwe
	 v30AD5P7rJUJsIyYLSFtKyyRV+DOv6NP5gt06hkBVfEhYDQGF95aEaf1lN9U4Hn+2rWzv
	 HyLEK+3vvZdiIrO+qYAQNJ3EPU6ONmOQ0F3pbySCkdC/TmWhdaQ3JkmueIlXrSu7D7QS5
	 SqVxKfpLKFapB9hKIRpHkwoJgZqkj0QdbQ/ISERHZNlcKerz6lKdwb+YKNbqhZKa4B1ix
	 v19CU2rIt9EcRFzEV7Qhrt7DNjN0xMLq/d5sGfXEDhIOLODkMEkZmnKPIU/mJLwf72g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X+dJiQGz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9266E606A31F
	for <linux-perf-users@vger.kernel.org>; Sat,  2 Jan 2027 13:04:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X+dJiQGz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24C4E1F000CA;
	Sat,  2 Jan 2027 13:04:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798895044;
	bh=d7AoRUtfhAjvULYVsm7biW92c9+5oXBnjby9ZLxAk/c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=X+dJiQGzo9y4gmLt3VDZ57MT7a0tuuPlFyvq5FNO0wP44zkd2QWbglJCOD7TB6+Ag
	 b/UVW2oqUUDdzMPSoF26nGA7Wum0kL3QCif0afRphRDZNX/SX3EaOBAidIWUNw2HXS
	 YsRmu6HfEdVHZX4f3TM6oZoNWmM+xXV/IeUrlY2dOhPVFoBk6FPuef1tEbE66+h7oc
	 xMl6ofxBbK7798qSo7qCD1qjIpDcNSGE4ftpt3lxCF9XvThe1fUwm/MDmGMZJ5Mk5G
	 cCZQkAxzyvRfixrPrZYZ7u5UDTfl0D8rlf7z3EDiVZw+nOY4hWKUbGyEzL9RMb1/yn
	 wv66WUeRRtMYw==
Message-ID: <sashiko-outbox-295433@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] selftests/perf_events: Avoid hardcoded 4KB page size in
 mmap test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wenpeng He" <zeknes@163.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20270102125518.2188668-1-zeknes@163.com>
References: <20270102125518.2188668-1-zeknes@163.com>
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
Date: Sat, 02 Jan 2027 13:04:03 +0000

> tools/testing/selftests/perf_events/mmap.c hardcodes RB_SIZE (0x3000),
> AUX_SIZE (0x10000), AUX_OFFS (0x4000), and HOLE_SIZE (0x1000) assuming
> a 4KB page size.
>=20
> On 16KB-page kernels, mmap() rounds RB_SIZE (12KB) up to a single 16KB
> page, which perf_mmap_rb() accepts as a metadata-only mapping with zero
> data pages. HOLE_SIZE (4KB) also rounds up to 16KB, so the mremap(),
> munmap(), and MAP_FIXED mmap() calls intended to split or shrink the VMA
> operate on the entire single-page mapping and unexpectedly succeed. In
> addition, REGION_AUX_OFFS (2 * 0x3000 =3D 0x6000) is not aligned to 16KB
> or 64KB pages, and AUX_OFFS (0x4000) is not aligned to 64KB pages.
>=20
> Define the buffer, offset, hole, and reservation sizes in pages and
> scale them by sysconf(_SC_PAGESIZE) during fixture setup. This preserves
> the existing layout on 4KB kernels while maintaining (1 + 2^n) ring
> buffer sizing, power-of-two AUX sizing, and page-aligned MAP_FIXED
> offsets on larger page sizes such as 16KB and 64KB.
>=20
> Tested on arm64 (16KB pages), where perf_mmap.rb.{remap,unmap,map}
> previously failed and now pass, and on x86_64 (4KB pages) with no
> regressions.
>=20
> Fixes: 084d2ac4030c ("selftests/perf_events: Add a mmap() correctness tes=
t")
> Signed-off-by: Wenpeng He <zeknes@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102125518.2188=
668-1-zeknes@163.com?part=3D1

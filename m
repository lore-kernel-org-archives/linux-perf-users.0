Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797572941;
	b=I+i/hVfE1HFPOFf6MaLuMhhVktN2Ab3D2LtsL1OJ3J2+0Su8YpuFWGc8GjUWUBoXjf7K
	 hflsHLzFCov1dUdi8QqHVe6k0p7wIVPDUEx+Z3q38oPCWt8/J/u00wefj3SrMSDeTdNPU
	 pYiBbGjI30uWiWvxr41IRinQIOfKj1a0Y6DRaE+cwu/zTUIXsUzLb+HGzTnqfGts+udsN
	 1atdbLAqbQPepkEHpqhXfeZ4peTHUNelfwwYfNcMd4yXCIlENsQBqFJ8tcP1cq3AkliC5
	 QYAO5jMHjIuNZlL6HQ8ZrPlxxNhHpzsaOL3eluXbCyia21HR6N28UZdxCqdJUBs0TgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797572941;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OsMhHgfFPXE+nXZmLoOkwSomOgKPC6xS65ca49eP0so=;
	b=TNXNyUyHHPG8diHz8Oo/roxDVhgNn5HwtteStq+ebigNESXSOl+LZzs5ZoUAZSTzRp4S
	 WCYSIS/y6bQl8HkUMeLhofjjqsT3IY1stO7vaetOuNjWIaZm9/jZ9TKQzylQVhxiyG0NM
	 zlblhZ7Y/iSLPZAfDpGrS1grkbADVqHTZwr8rHnrNjAFJPtA831UGaR+LbQ1pWHmHsIsy
	 KPRsA6oTsoWJPITUweKN9sB1CO3RuPgFcxL9RmevYfD6LrwGXQb35fzZYBBH6gXgN8b7L
	 YzC5Eyqm/84q+b0+ekuBQ4vI7tdLWkNheYgDHmsHft+SFsQcM+SkmgqLhUtNY1842RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HeebmYqr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB71A606A31D
	for <linux-perf-users@vger.kernel.org>; Fri, 18 Dec 2026 05:49:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HeebmYqr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49E641F000D9;
	Fri, 18 Dec 2026 05:49:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797572941;
	bh=OsMhHgfFPXE+nXZmLoOkwSomOgKPC6xS65ca49eP0so=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HeebmYqrc2j0OrkxPZizQklPmaZySEdbH7/wWr+LeYfY+pBOPXN9wQu8UEusRvHzu
	 +loDtaYacmJCDTK6eqg+jsG5M2fhjXYfcV07R4Ut2lW59q8KuFJFELv22rURzRmm9v
	 iWfA5oslsclg9BF0jOOsO+ULaX/sLgYRVRkicCW/Ad7vivipwKOUV3JeFBKhtxDlME
	 2cRrkDrsgunxZOZsx8lxFjl4TZnFo+nsGMNXYBxC5XZPp+KZ7uR86AScFc9RYGUyFZ
	 BeDU2aVFscBn8fqLoQUVI9hFNPn6nDd2Y64HhTjKICgaa4/Rocrk/Potb351Cgsy/j
	 b3XE8NvGZw1dA==
Message-ID: <sashiko-outbox-276786@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf/arm_cspmu: nvidia: Fix TGT address mask example
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiangtian Feng" <jiangtianfeng@linux.alibaba.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261218054404.387317-1-jiangtianfeng@linux.alibaba.com>
References: <20261218054404.387317-1-jiangtianfeng@linux.alibaba.com>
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
Date: Fri, 18 Dec 2026 05:49:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] perf/arm_cspmu: missing Signed-off-by trailer in commit message
--

commit cfb05016de445d1374653fcd16ba6e1d231c5120
Author: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

> perf/arm_cspmu: nvidia: Fix TGT address mask example
>
> The TGT example uses base 0x10000 and mask 0xfff00 to describe the range
> 0x10000 through 0x100ff. With the documented comparison
>
>   (addr & mask) =3D=3D (base & mask)
>
> the old mask compares only address bits 8-19 and ignores all other bits,
> so 0x110000 matches too.
>
> The base and mask formats are config1:0-63 and config2:0-63, and the
> driver programs both as 64-bit values. Use 0xffffffffffffff00 to compare
> every address bit above the low eight bits, without high-address aliases.
>
> Qoder, an AI coding assistant, helped check the arithmetic and draft this
> documentation correction. Arithmetic checks are not hardware validation.
>
> Fixes: 3dd73022306b ("perf/arm_cspmu: nvidia: Add Tegra410 PCIE-TGT PMU")

[Severity: High]
This commit is missing a Signed-off-by trailer, which is required for
Developer Certificate of Origin sign-off before the patch can be accepted.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218054404.3873=
17-1-jiangtianfeng@linux.alibaba.com?part=3D1

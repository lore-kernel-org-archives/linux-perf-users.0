Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928000;
	b=DjR4RrfSmNsSMx+OvdV+aBuBMniUwqGVza6CseE2+c+28O8qepwMYP6nIG/QgYFRt4pD
	 Kco6ESFBzbXGhDYYtHrurbrFu7PFYb26a8TbkUl26yDGBBcuQOZ/NYUa6/DFAX5qcqtGi
	 2K06heE8vZFdTMs398MqygiW4maaW/GZHJmE4o+Th5FKEc2hgXDctNNwPah07FJbW9NBs
	 q3zMG5ozsba1mOAn3mD7k6qzJ5QQlCIFqWigIk4gIUY5sxWJOCV1b4Snt1hEKIfeC0Nqy
	 fxY0+XRIAemV7XCxM3TB+Hkn3o3sp+/DlFC5lGRBHh16cKe+VT4zvvsipWXHH1xrWFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928000;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lQxxMXGnQJOlXjrzErWYbtMkhPgDt/VqRjCLcoqbi30=;
	b=dWrLjJz+50plSdGNN8eJR6fAIoGVUN7tquUP8ZT6dzIhF4DWpgxeuU8ecsy+iD56u8pk
	 G+WOiQUFPD/vjyJkSzO55iopOzVjDDndz+BNEvAPlTJO0w67QiRWLj+TQwYuuOrU+OTUN
	 OOlGZ44sJkT7FNjx7UZqIycE51qHUYaQbraXPHjjMSeyBy10AqB28RZxiOU3QRfuNAk1f
	 lNna+xWQLjXuv/5CaMzegBL5BwZJgHS4IHF4Ir0RjWkaa8JGyvge4xGVhp7IUm2yPqWkl
	 ok5wEOQcOdmg8VreBn588Vu71p+7JJkCrbDnC5XWlYZipvBkz/pkDtJzZ44/UFuljeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="UO1H/r+5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3EB8606A31A
	for <linux-perf-users@vger.kernel.org>; Tue, 22 Dec 2026 08:26:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UO1H/r+5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EF431F000D9;
	Tue, 22 Dec 2026 08:26:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797928000;
	bh=lQxxMXGnQJOlXjrzErWYbtMkhPgDt/VqRjCLcoqbi30=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UO1H/r+5wAuUfNvVrq8JWpa436V8nmcy62R72ymz/uLDzXpDejp2gS6MRcCxguaH2
	 iGw9pGy2jRvAtHv/ZFKlOd6+zX1O4nuWwqk8VZvSIDvYp/2M8qj2wIObbJsntupI5D
	 g7Qi3bkza4jKF2UaApwfyM6N+zLFwR5yXllj9t3mISs74XzsqRt7o9V1z0ChpMM0kz
	 eVXppMKE+H3wxUFvu5C/mgexLlYVqRS8xKqnOzxkhI0Qs9ZMcaP9cKH/8jAEYKoOfi
	 f09uErxHFrI0cRPdruSnbi7PLANOFHLMBVyuoXchxP6U8dB8Ywglj4tLa5sGQnp93Z
	 Ctk+IJ489d5DQ==
Message-ID: <sashiko-outbox-283988@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf: imx9_perf: Check ida_alloc() result
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhiqi Zhang" <zhiqizhangg@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261222082138.2240-1-zhiqizhangg@gmail.com>
References: <20261222082138.2240-1-zhiqizhangg@gmail.com>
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
Date: Tue, 22 Dec 2026 08:26:40 +0000

> ida_alloc() returns a negative errno on failure. ddr_perf_probe()
> stores the result directly in pmu->id and keeps initializing the PMU.
>=20
> If the allocation fails, the driver can create a name such as
> "imx9_ddr-12" and try to register a PMU without owning an ID. Check
> the allocation result before assigning pmu->id and return the error
> immediately, matching the pattern used by the i.MX8 DDR PMU driver.
>=20
> Fixes: 55691f99d417 ("drivers/perf: imx_ddr: Add support for NXP i.MX9 So=
C DDRC PMU driver")
> Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222082138.2240=
-1-zhiqizhangg@gmail.com?part=3D1

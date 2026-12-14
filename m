Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278881;
	b=MAyu3bR0u9zaPq29bNxFmlGrlGC6gozTXgnlK78pONJF6Q6d8a+44HCB5s+lVysoQvuy
	 sFdD0Kchm2Rrqbv14O5fBqkEkZejDrC+km3T1/LRnBxPy0P9akBa4xPSGgLvStjsy2fJx
	 7xksUPOkN4z9Dd+tfXh/hWij0NmLxrZBOsVbvs9hQ3pNQHAfFr/qSa5p/1Zx5sCjwIjbA
	 PLq8+WVf9AIT0ADzI7ycHB+ne3KIMrQ2cNM/HCG5Kqn85I4NwEfGqDHOB3JB1IUoNyZxM
	 pdWTQ0rqRqjWejgzg11qcYD1+8fiPFSgn5GX8v3dbTCGIlPDPsXrTu8Z1dJ3BrwRMFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278881;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zMwrk9LT5nwoK48VrGgHfUGG3cWS9+dk0K0904f6bgU=;
	b=MWEkjhIe75M89kal+o+gWaPnNhdiOkd5fFpsR3lbuXYieAoCkDKzQNopP1cYb+3EHuDG
	 LLUxSHrfpIIvfyQmzSYZ0xpAAgF4x9A89yMnMsNXjV4bTFsFzF5U9prfoG6+x8khwf4+r
	 xX1R73j0NE7zWl7+f5pKjGqbXzvJECS9x40mpdH3gbIB6qyhvFmKfhAl6k73VDqQyFVF8
	 2UjY2L3SrMRo9SQcewchCU1DKckJLzi7UsOk/V37ULopGLF131qZQMfWyKu04+MR0Uj9I
	 BssMk6kSswwXBIwpg9pCy8/ATlQMZlRfl2mXk+Ln/Cx9vAZ0YSZzBO1HWWt/8pHnUbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TJyEzo0K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10117606A329
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 20:08:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TJyEzo0K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 904E31F00936;
	Mon, 14 Dec 2026 20:08:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797278880;
	bh=zMwrk9LT5nwoK48VrGgHfUGG3cWS9+dk0K0904f6bgU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=TJyEzo0KMNe11taWv/hzgUcwRpmoZDD5wmPD7MM/LrvvegLhtbeid0pvalVSfZX7S
	 V1Jct8Z7d56STOfQCOXbH+P1Cgh7tcXa1rJkO29oofs/08VPn2fA86IcjURD+asRKe
	 GkJ02xbHf9TjJ5A13tZyncRYBeUMJlEWHieKsZexbaUrWaEVo6kaKqLjKMdjmVxKOw
	 rtBVC6AU9l/N0m2FWm3odM+VK6SQub5W/XWhlYtnVaqY7z3yF6lwWThudaz6kt6LZ9
	 Y2F/lNOsebnPLGqQvOkUUlR092dhjff9NgfJIMNAksgpnkCTZM/+F26fD19HoB6nu2
	 hH8G6t2s//pSA==
Message-ID: <sashiko-outbox-269406@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH][next] perf/arm-bmu: Fix spelling mistake "oveflow" ->
 "overflow"
Reply-To: sashiko-reviews@lists.linux.dev
To: "Colin Ian King" <colin.i.king@gmail.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261214200600.404230-1-colin.i.king@gmail.com>
References: <20261214200600.404230-1-colin.i.king@gmail.com>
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
Date: Mon, 14 Dec 2026 20:08:00 +0000

> There is s spelling mistake in a dev_dbg message. Fix it.
>=20
> Signed-off-by: Colin Ian King <colin.i.king@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214200600.4042=
30-1-colin.i.king@gmail.com?part=3D1

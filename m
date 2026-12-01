Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796148736;
	b=3zTa5MCG7VV+Huy7oWlmAYdzJabJQGjpo16PCbNPVl6cVGn9i902bLtESA2IowSsOzoO
	 DuIo/aGlkR2Tvlhq7dYQUSAQqSJL6KOK9KiUlJlu+uEMpolonfqBLSIoP03EUJH7ar1+U
	 Tx09fUi1T/ri8UKO14ghZj58FqSQ8AgKSKBsJbSafeEAXRHwQ43DoVA5HEMfSw+bQGPiY
	 Kq9kYbIv3MaZsdRj21KOq2uHJRx2rs98VExpBwmfPiEpQnrh8ykDCB48f0aP7NdyEFA+/
	 ebCD/xBdQr7pxQh4xM4Ui20qORHIFrJx6a2xETAF9zJyzgtyV3aDvGKtK/mwxJTdfEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796148736;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=EQnaNM5ZX2gZtc7vhrRTwtbVwNDQviDopiHDihYM/co=;
	b=VRJwq6FsndCllI2gXDq4JiAcd30OQw127/JpKHiP76pxLekxJXCV5NDpUsor0sXgHvKe
	 1iXPExXCpGMI58HvvhD70BPloDdBAeWa9QvwleRfSHJtIKrJNgTaXtDRU/hWXJwmIgujp
	 lPfALzonkQCY3bMgLIo6Y6S2BreqbDTBdwxQA86BLOHiF2VQVP7K4Kjg4zVYlXnNJji2y
	 2Ugni8L5pyzT2ilNanmvhRcjNx0DTeg246VgcV19XQm+9oglsu1h0r0Fvc9dEyTgCle0s
	 +DGcC4uP85iyKxyABNFNj+sR5ZNIHFjh87pjmIOpOYIUbJK/+FUluTs518ShHVOXdIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cQ6DtTJQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5625E606A32A
	for <linux-perf-users@vger.kernel.org>; Tue,  1 Dec 2026 18:12:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cQ6DtTJQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE8041F00897;
	Tue,  1 Dec 2026 18:12:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796148735;
	bh=EQnaNM5ZX2gZtc7vhrRTwtbVwNDQviDopiHDihYM/co=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cQ6DtTJQ/LdKvjU9dJ2cO8CGEc9Lh3sE4KClRxGZYai9BXY644fpHxAP9f1wtV5ZV
	 enMSOmSK9DabHk6+gcfjd2+8xeZVzcBpbx+Wow6EwEcgYL2s9AYc5g/Z2djHJJ1zhF
	 WwJP53FSWIDX2fOd47VNBhHEwZQRt+cFAI2UFSAgWkD/gbY6fHhh3taLu4nO8xRrb4
	 IciXvyROGl7ey+6Kz5PknTH+6Lz3LsUcD4zMS9RGRYn6/JtulxCvV/uTuujrKrEXE7
	 sl0IcrlJTv6d7dCi7/rYQ+H0sVoO+tn6XwGd29B3aM0nbwm3DTtzGD1d/lY0J86z2V
	 6Qqo/PfMpkbaA==
Message-ID: <sashiko-outbox-243944@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf build: Do not print PERF_VERSION with make -s
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261201180855.740952-1-sashal@kernel.org>
References: <20261201180855.740952-1-sashal@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 18:12:15 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

> PERF-VERSION-GEN prints the version whenever it changes, which is after
> every commit when building from git:
>=20
>   $ make -s -C tools/perf
>     PERF_VERSION =3D 7.4.rc5.g253f86660c1f
>=20
> Leave the line out when make runs with -s, which
> tools/scripts/Makefile.include exports as quiet=3Dsilent_.
>=20
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201180855.7409=
52-1-sashal@kernel.org?part=3D1

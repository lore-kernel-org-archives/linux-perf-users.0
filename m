Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403087;
	b=dXhmi61nVx2DGmsA0NmSgYhGhlxWTXES8bOVZX4NrdxsUmli5b7T/dr2sMEaGw2LIB5d
	 1B5pf8f+d+MJ4S+hZloSFPk/G3yAO+FbMNuVyQTx3ulkwEItAz/cKWvYuIVEjgwDUhnYC
	 heFoOP1ujMgunOxKSXbGdH+jz278L0KXZ0Ih2FF4+mCyN5t6VNIGMPu5q05lFaGFvD9cw
	 qR11SaCRUCVgZ1A7qjahyAak4GdvZvKw2aCmjRhn7GoB1Dgvg34M9iZzZPeQAyifO82kW
	 myi6n/plQ9ufpSGXnh777VRNTnCsh5T7s5HmP2O9b7ibe/r7kxEfRX41wk7q9f1Fa3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403087;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8mU07fXxFGJklLEWeJ/+XWbXthLc6LYsxMS/AlbLdcI=;
	b=g1TZMVn4IzDIL8jV+EEdA82NXORF8yenaBjlBZ83zogVDe7/UUFal/ngijysMNOR+GKi
	 idy0E/M02VZQwfptG+ojRBKMJwfV14ah2K4FNoBwc3GfKRh6/ZYDpEcUlH2GRCraAhkHW
	 BTr+vE0up1f3ULhKM60rglYrzmEDgN7lHZg7W/O1SiwZA/ifzl3IhlPAkeALpL7GKCHo/
	 BM0kXvqAmXdYdxhzVF5nfXmFMm20C3btjRQreeK7E+6oTVoCWAFQlGwduq2Vpb9MSTMZs
	 9Iq1pi0BI71gFoWXS30CqXD5Pv2O3l4kwl/BjhUhRKt9LYZS8r92ikYTLDUwiAJp3Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vy7Teliv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44BF0606A31F
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 06:38:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vy7Teliv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEEDA1F00936;
	Wed, 16 Dec 2026 06:38:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797403086;
	bh=8mU07fXxFGJklLEWeJ/+XWbXthLc6LYsxMS/AlbLdcI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Vy7TelivXTg7WrU6+NYZ0YFYWUKuT5e1Ofruovua1BJrjoKfZeH/UUK1JM2+uqALb
	 OoGhlrt2Leeu76KTWteouKUhIqOPEcXmpWVMjNbsqw0F6Rmr7rhLI4k9krf9xd7L6x
	 PdkBi2HQR5XhVJk+lcWDWBuSdqz5Sa7v7iAr1gs2J0Y0Z0BgRniPqg0+pXngRfxGjz
	 2641kI17CpXhK8jKBUXSm5uUkAO5/E+BIyeuTT6zO5j8PLpdW4FIaKNHp1QMBf+Lcm
	 QJ0duXFgN6Zl7cXEuhWM5HdxGOpkao3BSz0GYcpkmnL4++YyfVOccz6FIWwW67hs8m
	 odJDNAVkpfukw==
Message-ID: <sashiko-outbox-272322@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] perf/bpf: Fix BPF program inheritance and
 overflow races
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261216062531.488569-1-irogers@google.com>
References: <20261216062531.488569-1-irogers@google.com>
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
Date: Wed, 16 Dec 2026 06:38:06 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216062531.4885=
69-1-irogers@google.com

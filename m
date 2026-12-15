Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374728;
	b=bOh0du08toTjJBzuM0aQcrdDEOUZxb5UI22bI+GbBhHiulbBv0+jnhivoccvpgbxoRp3
	 zq96N3lIrW4RcBfsjz8d6f4Ucav16M8frflXY4IGvxzOTHL0crE81y30cYC1qvF2l/GT0
	 PtP672AUKZlCMDQwdIwvwf3MgGxgM23//12N/45LOkTMw3D/XR+NA3taboHtnV43KZiig
	 DGzBnq2TYLx+x5MhcUcSBYN4B+1w5cAOluTh221L/XBvEG18NufTnFjF6IpJ4fdMnjQp/
	 SHDJ7UfqrFgdQ6uYzacn538Vsd+skhwLWolSCbofujdsXcQ9h82AoGFWnC2twG1cDGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374728;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jfh8hNNloZfPLLDCRvZdaUG+cbJy1iMehsQzPM6n67I=;
	b=0gZipq5mi9bXXH+AU0IDM1DbDfDhTGJNrZaN/12nYbEp+p1rDZeMQTk7mYXWUnjjEnom
	 2dIHGLAT4D06SHzL6eNM/E9QrEj06rtZDpwhnL2BZ6Xf8f5wYvX/DSLVolaOpzUYTbLuE
	 SDjl2fZkpl4C3EY+uX9EKsPyZNZN0v+6hieoFkgopRXWWf/JpDSE1MmDLnuG8Zt1bxqNP
	 Ayl0sjUYEAkkV2GBBqTb+cUpZk2peLASESqG5SdyddZ7RqgeZXzyIG5oxfnGN+8F5LU7X
	 nyWjFu+XtOW1f+EVlIjYYxIxgPaNUynNLtcgeNxGJtDGyR7vO+61l26vA59dXJizjlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EesBSX7X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F3AA606A31D
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 22:45:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EesBSX7X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DADF31F00936;
	Tue, 15 Dec 2026 22:45:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797374728;
	bh=jfh8hNNloZfPLLDCRvZdaUG+cbJy1iMehsQzPM6n67I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EesBSX7Xj9iKEm63GpxlRxetuasajpixLXsiXaLoOdx7+E+sL+AlmLCsTjbpSQN26
	 CYdkmC1j7/zs432MC6z9x+eXa9nG9j2iLEJhGmwog5e1Ymw+ejctXB/dFr8oavQada
	 6Vc9aXAuQ6MeC9z5JhpsVumYyClvLR+BIrVfwJItbQNoaoGOU5Ma6MwnaClLAa7gtt
	 vMbo25AAjnI4AFxVdzLFhqgbNSKCuwjD0djcap/VF4evrUMvrxWBvYiO+fYMIEEzax
	 /6T+6zluK78h/I31vMa3cQ5mrI0Axp0PJ2JldusfO2GTqsqqZzeuIkuvasFqmTOijE
	 +y09EQ2KsS8Ow==
Message-ID: <sashiko-outbox-271533@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] perf: Add and apply __must_init in tools
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261215224055.2181602-1-irogers@google.com>
References: <20261215224055.2181602-1-irogers@google.com>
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
Date: Tue, 15 Dec 2026 22:45:27 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215224055.2181=
602-1-irogers@google.com

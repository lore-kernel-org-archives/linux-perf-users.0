Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597837;
	b=qd4lrEcTPBsZQ08mCBxjioraJL85oDoVUbjD+8MXC6M1rDaA931UqK7w+/OTC5DAF8Jw
	 6K036TWnaOwHHKLrlD6XYN2tGvGZQ+ufiCFqmUb4BEpNlcC2mKUiogmm4bC4DplSF6Ho/
	 1gVuUa9GoAfPEFsUfeDe4iQ+/s7TrXTHpWX8FfSBiCyryxnU1WYZnQJrreMRHVSVaUZU1
	 S4qmD3dLainBY7Vf+vXbf4U6tPfVkzFRIlblpq1CYcOc6GfxH6eZxMetbRPyyq0n3/3KM
	 7jbxA+GsEBnAu33YZ9xvh95ifvu+d8ZJ6LM08XXy8wZOMb6/IvIp9NldPI9sW7aQRsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597837;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=jCAPLmkYG9azI+7Dl8ZwpO/JOBDqvFQuZT0bOIaBMd8=;
	b=E6L2pi6anb2HkUvzBKPgRz3CmvaZa3m/RO9ET9JCQNHLlQcvCsjztOQUzMrKLfDSV4BF
	 H+xqtVfv5i2QTn0chiS4m+a86BGbUX/ePvy7FtuRnb1/KIIXcssUwneTsPVEjG8oDVfor
	 rcilC4+/nKYDcrF7/Dp7h1tvLHObp3LNBkUgv3B2JvXnuLw/3z1827bhthThzLEkRV3dF
	 kXCR7/HMWOa1mGvWKW4xXmFEW+Lbj+Gp7gSCb3Nw3VUUX2ODbZz4gqbaD6+GmrqzvESod
	 hUqdSpUZqHA76CPwWcx3Ke8hIPiCeFQfa3FeHg8UTegCOBG8GkxsYiQlO3cdkr9KQfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z604Yrcl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F9A2606A31F
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 22:57:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z604Yrcl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C48E41F0092B;
	Sun,  6 Dec 2026 22:57:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796597836;
	bh=jCAPLmkYG9azI+7Dl8ZwpO/JOBDqvFQuZT0bOIaBMd8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Z604YrclQZa+rBOxt2pQy90NZ49gbnPzgRMs+mtjStHvoQJmJbwPeqc2mblxD2mHJ
	 zcEmR7h7S4TihZuvScPgr9SVm1bVxRfBHppLTbrmzLPe/ub7sr79miNVTqR9ynzGFr
	 Nxzm/zh2gYY0ACJjAipz5AiS1wKL5ARf9Qb37iVl+bQNq0rEsGCA0lHpxTA4PgFh6h
	 xnUAbB9UuBtm4iJDFMoTupPHYBoEqOQA16XvhRokFf0CufbzSxXD1TxtA3aIVY4DRc
	 CZiaAdAXa4HP+SA9ikP2cqgOcBjyxDbfBbOtW1l4jYvOkvwaOCPO/Jp2i13LiiFBmb
	 lEuDtOXS6dB+g==
Message-ID: <sashiko-outbox-252985@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 06/21] perf dso: Add dso__data_is_open() helper
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namhyung Kim" <namhyung@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261206224731.3306351-7-namhyung@kernel.org>
References: <20261206224731.3306351-1-namhyung@kernel.org>
 <20261206224731.3306351-7-namhyung@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 22:57:16 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf dso: commit message lacks rationale for helper and unused
  type arg
--

commit 232ee894ea6b3fadef797462e15a7bc49e969ae1
Author: Namhyung Kim <namhyung@kernel.org>

> perf dso: Add dso__data_is_open() helper
>
> Add dso__data_is_open() helper and use it in tests/dso-data.c instead of
> checking dso__data(dso)->fd directly.
>
> Signed-off-by: Namhyung Kim <namhyung@kernel.org>

[Severity: Low]
Could the commit message explain why dso__data_is_open() and its unused
enum dso_binary_type parameter are being added?  Noting that this prepares
for per-binary-type data caches, like commit "perf dso: Add
dso__data_status() helper", would make the motivation clear in git history.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206224731.3306=
351-1-namhyung@kernel.org?part=3D6

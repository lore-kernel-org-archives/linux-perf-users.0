Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797194991;
	b=zgoIjwaAPhNoNryZfYbRMAZsHyT8LTzieXvdyBN0cLMqiM0+sgGTElwgG8XY/qASXyeC
	 IC1wBZpd+A1Fvdft03mmt2vyxff06QVqnMEpJMAnmTBwx0V4WTgLO2HNytTCrwezkVD1k
	 1Vley5zKHLZ8kBccNA9zNa0Q0ZaPEMbf2GHuOAVu8vISjRl+OjTCOH2hkZkldj8kYYYQS
	 n2TjAAdiZOUROb+eRJDMrO8ekJJLp6fn2EiraEYmh+q23U4JuZ/P0s0/fXEvaZuG70AYe
	 j+yyZgv3QHai4uXxmpHo1Z0gupJQhpg3/teRr70EMgVfWh8W/T4sHkbP5arL66H9bsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797194991;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iRX0iccjBei8nzYP59qn9Y6xsqejvQngD3xmrFyxUew=;
	b=ImvVPiKWe4DtBPW2ZEpiiTtig1L+Ojl40praMNZaTlvx1on7j2/O7v3iX8EKIU/zuJ4p
	 ZPzQU4R/+HdZEEYeX0FrzJMO9iLIgzaSYhYXmdhM6TMDrmRMy+F2J5+s5mjRP5a7ZMfIq
	 jIRNz9dK399JMmKc/05hXA91YMnr0axfgkMj0UGjpzcI2kG8/9YdMbyQ4CUoycEk8xIrm
	 8QMJakBuMkTfz2GEwMq+Sfvx+JDNwtjWpviejp0YopkbggNClmDtiUVRZLdeafUgK81ei
	 +z5ATEIOleFkegXFCPEvRU3G9VBMuXmZFhC3uorBRi/qjrqSJEhqJ6TNAZw6Hnqgkrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=URePHd6r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15B60606A32C
	for <linux-perf-users@vger.kernel.org>; Sun, 13 Dec 2026 20:49:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=URePHd6r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D256C1F01562;
	Sun, 13 Dec 2026 20:49:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797194990;
	bh=iRX0iccjBei8nzYP59qn9Y6xsqejvQngD3xmrFyxUew=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=URePHd6rW7B/lf6DxGW492Kbl2G3JXIvGCoR4YRyyLLAb2yASqS0hqCf0T4Onx5w0
	 On1yzMVIOmejeKA1QygkAf7qcyPeevzLwB+R/xiwvPXB0IpLTASd0F71s/DgyeBEdY
	 t499+nwIeENNaaiwDfP+ZxO4cGw7gbGDFosFjM1wGnV6URCEGjSnEGtuWkKjdVajWZ
	 LKTMw7dvbeMOXuN7cA/KbzrBIPQ2P4jVpUC/luAU9Re5F38dVL2CRp9/2eRR44/8HN
	 zRTJtdOfEhTXpkpyyHDW3OFUBUS+CfHVqf6yi52kcrY0cnDR2B9x5C8nsk9LCF4bBx
	 GLmnOTnZGqXig==
Message-ID: <sashiko-outbox-267248@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 0/8] perf annotate: Data type resolution  fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaldo Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261213203354.18620-1-acme@kernel.org>
References: <20261213203354.18620-1-acme@kernel.org>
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
Date: Sun, 13 Dec 2026 20:49:50 +0000

Sashiko has finished reviewing this 8-patch series:

- Patches 1, 2, 5, and 7: no issues found.
- Patch 3 ("perf annotate: Pass the annotated map_symbol to the..."): 1
  potential issue (1 Low)
- Patch 4 ("perf annotate-data: Split three operand x86 instruct..."): 5
  potential issues (4 Medium, 1 Low)
- Patch 6 ("perf annotate-data: Free the whole browser entry tre..."): 1
  potential issue (1 Low)
- Patch 8 ("perf test: Skip the data symbol test when recording..."): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 3, 4, 6,
and 8.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213203354.1862=
0-1-acme@kernel.org

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079198;
	b=NCe3MTaZFbJyFD/SO0RXgDeaX9oUP3ZNCgJV0IQLe2JwZTUCrkCjqJW1T+QomoK68v/N
	 xikyo0RVCPk81JtZvDukBr4ItLjIoqNDvw7g7WchwOii1DhU/KQnN4rX+97u5I0m1bzNB
	 c/j9ls25WR2mVqtGGJGx1QbgOhJIxNeg9tbNZ7vH7IhUW+zlwZstjgyWKg72skkXBGJCn
	 nXQ2/v5PJHOXebkuvtQjVcMTLriZ+QvIqh++vp0ybg97bWDuzRrFHn2tDA0LHaKG8N4R4
	 kRW2kXs3R2pNa8xXjWZlCvq9r5CEjS8EsaOKrIE4eyVch7zTulOOd8bil4OUGHgOT2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079198;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=KkzpE7j81lU2IcjYM45oWC9zY7Lt1J6AtfSL0eD+ddY=;
	b=fL/k7EEQ3Syg3o/9QuKy15VvahuDInar/7jHf332BWPeFSptwLq/+wO2HZm4XJh3yRzH
	 aaKnM7NFUbI7gehExq7RJTDrdLb+SVtQgHlvXElzDPBeuEAjzDGrx5//MIkJoItnuaets
	 ocVKXyQRFz/xI89QoqPtA4WvaFuv8u1a8Zs5xk105hEp3BM6h6p+TaQSuiiPiQo09TgOH
	 n1hrG1cJElKrVHwE5it1LTakBETxbhazObp32x61N/EfzLyOcZDWGdN2Yx2+3TfclU0CF
	 lqCmdsGsg8BxwlGDLTjbHNMjxYxwLLUMEA0PATdDwzpOOcM376yoEUs1/O/qOVkopGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EgQjQcWR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93221606A320
	for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 22:53:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EgQjQcWR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B62871F0089F;
	Mon, 30 Nov 2026 22:53:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796079197;
	bh=KkzpE7j81lU2IcjYM45oWC9zY7Lt1J6AtfSL0eD+ddY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EgQjQcWRz68GXVOR17myRc+O0cdlGuJ9EaJMAnTNm3kDmEJtLnl2ydhNHq8qynXkU
	 8jVWJQFMAuAPX9XYNWN2V1gKeAOVdcLz1/H9+SwhleXmwSuklSAm2qADYYgNx+9vid
	 P3WQm7ADt0zIeYsxA0YSsh5gOQeRSQ1GBAKAsoxAg2U89nwXmjFypa2O5oIgtxec22
	 ABBaSATVXu2VbQ+l1v+w5ItQ0qWdoSNCVMrDTrEQGZ5dMjSfbsnvHcZvaF1cUIwrD+
	 TVT1+EgvZ8uLFdNMkKcUgSu26uUng/DakFtnQW/dAdNwLBryiGcrkyt/BE1zzU+Dl9
	 36Ll0caSP/Yzg==
Message-ID: <sashiko-outbox-242149@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/4] perf tools: Fix thread cache race, stat per-pkg
 delta bug, and memory leaks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261130224332.79575-1-irogers@google.com>
References: <20261130224332.79575-1-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 22:53:17 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 4-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130224332.7957=
5-1-irogers@google.com

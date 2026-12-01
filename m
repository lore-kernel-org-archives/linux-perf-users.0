Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796166753;
	b=n0T+aNSzHd5RAAp913dQxv5H+sIBqDMs1VTaXUKRIDPxPmT2LjxYwspDgJUfrTJNg1XA
	 EzhRzeRAtSXUIqPGEStEVE72edByrIUO0hdLBtHzymmvPoqwhtUvvJB+vZE+GN//XsVkd
	 gMA8+6s5Yp2NYItpxrM7kjctYifVttp0A99af8KyFoAPU6jNWSO7n5MRePsbUQmOGrmng
	 jc1vynN2ArTqxDSePscQvt3aAQSLpsPf9jiM5KhnuS9Ftiz7m8etPxF8TihLE55aegF29
	 Lsms8fVIwgDG1npVVdJ+cEYrvFNpE+lfpEUaIPD8Olo84DAc1t0OP0RzqjUmsJr4DWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796166753;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=riFt7fA0fsv5/zjXEOwvIC6GPq0PrhtLD/H+qCAXUj0=;
	b=WR3mgMP1544xzweOaiJ2azJml/TOauWaM1xR8Eenjf99nvJb2skTnAZ2VXGmIT2UWzAQ
	 NlhiwesumSZb0PbYqc2fbBQpE4S3c5xAOVXn/07pcj5GfwkC/2WVG+7e78ZhwuU5Bz4fV
	 2J8aND8iPAC+2dmZPFv2QfILxvRfby8GTD8Trra5TigpNDVeA9gQOb7yUmxMJTzJ7fxuh
	 Wj6RiL2cV32h2auMOviC9Gb31JBoCAHJ39Br6YXp+lUlrUxlBZR62V3KOBPMS0xCZAyuS
	 UHOLMr5/Ofvplb/CiUGVkEPiQlkPCkNn98iP/tkDgDBkj40g4jObRYhYCXW2fOWe1iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lA47OWSk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21D77606A31A
	for <linux-perf-users@vger.kernel.org>; Tue,  1 Dec 2026 23:12:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lA47OWSk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEE081F00893;
	Tue,  1 Dec 2026 23:12:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796166752;
	bh=riFt7fA0fsv5/zjXEOwvIC6GPq0PrhtLD/H+qCAXUj0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lA47OWSkpfiLycd7Dbt8T4GyICx2jc8X3jsdZB4/usOOBvly+HqFHbuytUiTgEy02
	 U17+KllsU7C9FNnaNJBqAP+7QIha+PAxckq68plv+Ky75svlhLoaKBTUKGkNS3sG3X
	 nFlMUgvHxH09gJEVPJ1+fsYC6w27xiTgFBky+SljnVedNsDIHdFFeYp0pMZX4H8wl6
	 qOp0cpH435sk6mmm4urPvXG4Xeqx4o0j067o09K31oLZwY7xH5I+HQ0ZBaGssMaptK
	 hjnb8VFw9YGHHXh9zqWqrkjdMxyT5NhhdkAof8Lc6TSS4ZRQEN9j4bXuSmDBD6QRq/
	 SM3tVWPbXl0OQ==
Message-ID: <sashiko-outbox-244373@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v3 0/3] Fix duplicate caller frame in arm64
 stack traces
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrii Nakryiko" <andrii@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261201230247.73877-1-andrii@kernel.org>
References: <20261201230247.73877-1-andrii@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 23:12:32 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201230247.7387=
7-1-andrii@kernel.org

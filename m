Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827380;
	b=beOp1rrhGFvNbVv0qOep/yE+E9UbzBYA1uOPc4bh7FfOqkfbMemJ2/lXgKC7YoMUzHDm
	 FwMqtJoex/ZStN4/VyAz1iaUghMw+60bltqNA46ewAxMQH+bKjcaPZiaTHB41zhBs0Q9m
	 fo+BcE0gL6M8bEKl/mP4zRVgI271EIramgKxD1udDUwPNNI5y3RH/oZjB8tmpVFwFdSy/
	 Z26JTlMx7qyyHvieaMveCHUS4PMLBU+fFHPhd9OP5evWNy7Ywcz6N9v1crsSi87TVJHuj
	 PRpHyEsCdUUfqLy1XCmvqlw/vtyJyHD5gyqpkaYTGOWyr/5guoBh/PscwxV15AdSUow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827380;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=N6CLwfTxh2k9O6D+0KZtwJHJH3scLQUidc3p5pyZucM=;
	b=yCIFrg3XJBADrTt57Wa9eXWRdBPYDWKFyOg0N/SathxBjCKfBWGuaXAGas1lILb94kli
	 He9rRtLex+6uQ5uIp0FhcxXrKXOCZLXc3vLZ4k7wJc2pSuVsR7+JtlvUeG47TFGRMSGI6
	 22swCriv8Sq9F1TI0Vcb+e1dSUn5bz0arn8R05pWQAANNOk8xdaNSOjPpP2cuwrgiR3ro
	 NVS1ve7Al+EbAueJIXes1fSc1G8TqRbFlqZfFCsr38ynLNhkMmScc5yiq2JJwRDiqZhD7
	 iCr/ODEQIhCQgFhRpMEYK7etoiVUQ53Eyd8ognhUECP87T+Mx0Z30R+8V8Him4asvMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ci9PnuxQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11013606A31D
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 14:42:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ci9PnuxQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACC6D1F00936;
	Wed,  9 Dec 2026 14:42:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827379;
	bh=N6CLwfTxh2k9O6D+0KZtwJHJH3scLQUidc3p5pyZucM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ci9PnuxQNAg71g+H2Z2Wvc5Gy2izDmKuj3JH5LS8ZQzi17SGd3usegVlNnofU3TsZ
	 lLrO9X47hl5EcixEoDFF6uE6Sfg6Ai/FmeVxVo04lWPJJUbxvRosnamjkl2NrRqZ8N
	 Kcoljf/H/i0zz7jIFhzSZL1qND6ee2XNx9ZF2bHxqN7IEgyMYJW4yGXsLaFCZaLDy7
	 OwOc2WTyDOgpw6yvhfPvJJbWbDQWFohBQIP7gMaFUi4o4++IqJ4/P9KgKXAhHPo8bN
	 PXVGUSvthhVrUIa6nwcFlEhxzpnVn9Ekik1AyonGxs0al3A+Okz/TOsv0Be6YKeTq2
	 i90MX6X/45Dwg==
Message-ID: <sashiko-outbox-258952@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf/core: Lower the perf_event_max_stack limit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yingjie Wang" <flashhhhha@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261209142221.174832-1-flashhhhha@gmail.com>
References: <20261209142221.174832-1-flashhhhha@gmail.com>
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
Date: Wed, 09 Dec 2026 14:42:59 +0000

> kernel.perf_event_max_stack accepts values up to 640 * 1024, but values
> that large cannot work.
>=20
> The per-CPU callchain buffers are sized from the sysctl and allocated
> with kmalloc_node(): PERF_NR_CONTEXTS entries of
> (1 + max_stack + max_contexts_per_stack) u64 each.  With 4K pages and
> the default MAX_PAGE_ORDER and perf_event_max_contexts_per_stack, any
> value above 131063 makes this larger than KMALLOC_MAX_SIZE.  The first
> callchain event or BPF stack map then triggers a warning and fails with
> -ENOMEM:
>=20
>   WARNING: mm/slub.c:5459 at ___kmalloc_large_node+0x134/0x180
>   Call Trace:
>    __kmalloc_large_node_noprof+0x20/0x120
>    __kmalloc_node_noprof+0x586/0x750
> [ ... ]
> Fixes: c5dfd78eb798 ("perf core: Allow setting up max frame stack depth v=
ia sysctl")
> Reported-by: Xianying Wang <wangxianying546@gmail.com>
> Closes: https://lore.kernel.org/all/CAOU40uAHO9-59HB2VmCBfC5OiNg3BZBd-32j=
phtRd-nkvhD6Dg@mail.gmail.com/
> Suggested-by: Peter Zijlstra <peterz@infradead.org>
> Signed-off-by: Yingjie Wang <flashhhhha@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209142221.1748=
32-1-flashhhhha@gmail.com?part=3D1

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798074436;
	b=Re8CGCx5ykI3bwMdlrDn5CmzS/HOSsXfj3hIM2YOXbeZapZKq+eUBJ0z1o9vDGnb7lkT
	 rfoiBhbL40bQQJzDmJxyNQB84RmbterQX/YGDGXsDEjOb06hmwryUw4w8GbaHjC7gfraT
	 8df4IrwS//oIpskKNRuV/qGTE88kFPBN13x7DlfJjJL03KQV0ba+f6cNE3D7YFCcLB5eA
	 5SGkDbOsAMDagnLSa3Rj7brTHH6SKsYErFJN+oOdCa56qPRZZiYW2du55QM/9mFxGNN0B
	 geJexUkPIJjGwEbg0dePcLUranEMR4a5LIgbCjHKM1TzM9EMFtHjAKCbnXzxjjqjSag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798074436;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JQIE0qs5ABjCCzHjQ/T/dDGqmUIVM0HgcyCM3sbZzLA=;
	b=ARueWGCgUs3U+ZqOijMcPlVnGmRUXbRrZJawOk4fumUmWhMj8QywySUNXhcx9hA8Z1Sy
	 piJ/CLbTzjLYP0VNxOUomeeYPrk1bEtes2EyJSjCA5185d7XrJMwS/wyWBFcc9XULrQxw
	 RoxItSVzlhCzqps1h3lrys0oPbZpsPku/bBDPNm/3M7Rm7ttUTn2wN0tHhb5jPn0hwDh4
	 aTv/no4Uzx88/o2LRZoZaUvbpb3NETWaDQksiPud8RE7hWBK9c1DfsXXLX8VXSW4j8uO3
	 Ucsh0UERmbHGsGLtLOTX0z7301wM0pWgO4osGtCMLdixaGZKPMbaqd5pgPbb2sK6UMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a+l3fLiy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06BC2606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 24 Dec 2026 01:07:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a+l3fLiy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C19D91F000D9;
	Thu, 24 Dec 2026 01:07:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798074435;
	bh=JQIE0qs5ABjCCzHjQ/T/dDGqmUIVM0HgcyCM3sbZzLA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a+l3fLiyge8mg1U7VTnD3eKSybmgV/r7Kp40sHH5K0wTvwuZelzvm88lOH6UA0Jas
	 vU9HmIa6QYkexzereoVTsdydcsWRXVQTRLqpgrBJ+Az/i65s520lQDNGvfmi+d+fJA
	 M482VKtWk0tT9Fq+lXT0leq/6yfx+CXGHgKqx+qSt3kxqe0XmhSbM7u4/vXzr+B03l
	 AcIfJ6iE43yc1D/s+b06b7O6+YTRNruc54qNRfUyQ43lAiTFjs60xssOYG7csdPM3V
	 eC44QarYtnTb2mQv37K2mVxRRgi6vjk7Evn9Dld4l7D+jYd17YEB9DWHIXemiTk1sN
	 8i2Njie1w9oGw==
Message-ID: <sashiko-outbox-286682@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf header: Free CPU topology on all
 write_cpu_topology() errors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gengda She" <sgd1818520@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261224010300.3592671-1-sgd1818520@gmail.com>
References: <20261224010300.3592671-1-sgd1818520@gmail.com>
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
Date: Thu, 24 Dec 2026 01:07:15 +0000

> write_cpu_topology() allocates the CPU topology with cpu_topology__new()
> and frees it at the "done" label. When do_write() fails for a core_id,
> socket_id or die_id, the function returns directly and the topology is
> leaked.
>=20
> This can happen when perf hits a file size limit or fills the file
> system. The callers skip the feature and go on with the next one.
>=20
> Jump to "done" for these three errors too.
>=20
> A static analysis script flagged the leak. An AI assistant helped
> review the finding and draft the fix, test program and commit message.
>=20
> With perf built with AddressSanitizer, limiting the output file size
> forced writes in the CPU_TOPOLOGY section to fail during "perf record".
> LeakSanitizer reported a leak from cpu_topology__new() at 40 of 77
> tested offsets before the fix and at none of them after it.
>=20
> Fixes: 2bb00d2f9519 ("perf tools: Store the cpu socket and core ids in th=
e perf.data header")
> Fixes: acae8b36cded ("perf header: Add die information in CPU topology")
> Signed-off-by: Gengda She <sgd1818520@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224010300.3592=
671-1-sgd1818520@gmail.com?part=3D1

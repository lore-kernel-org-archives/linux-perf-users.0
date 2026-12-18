Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797637043;
	b=E4lxwjISz89ubJdMTTHxVqQVdQkB8zSXhK1Tvnqg07oCtPRu/hXVWXWwBcN6prMUoSkO
	 9lT/chqGI1GYdUISByBHPWTVc6ufwZl47QMZmdEsaICTEverISNG11NyQcnlYvxujdibr
	 Siu/d4NmMk61oJ5Zqlqp31yLAPSGNV6zxOK5RDHEoTfcWzZaux7iD1MmL4whvVVAXEMJp
	 uRDNhyn8rlTWcZM0D3PGhybQcpG0/98s9Km0h0St9zVHkP0w8c1Em7a82xoNc+ILsC5jE
	 m6LEQUZT10nEMKW56Hakqbj8AygtbbkliL2CYnunFAqZpjbpiHpamVBllr64dET8IwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797637043;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kMGlDmP16gZIhHKonfgtrkW8XyxY0WIjE/qulG3fOSM=;
	b=XbdnpYzpnaxLn9h9VJk4KJLt/stPtyYsCdWBnt5EsIa0c30dYsB1khT/L721OQLHisWz
	 6PhfM41WaMUtjYkhtSbrDQ2fVb7U5NQMWX7c500oMFFBP68SGi44V9gLMpXaExPQmCqIQ
	 AWal64AqjOTTdpPw+Uv6t630j5rE0T15WMnKjYtWcwVmOT+MEA80FY3enQT2hoROIEmAZ
	 ZHfMy2a16WU0NJp644NBs0xkADCycIuLfmJxhyYHDevh2PrxbDQrZiJ7MD0L+pOlBFx9U
	 q/i/THZVszPqCh27ahOX2JVPcvDRu202Jt8QGkv8hNJvUgTZ7o7YoiXDDsKPMNigzHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b1Wbu7Tr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EAE8606A32D
	for <linux-perf-users@vger.kernel.org>; Fri, 18 Dec 2026 23:37:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b1Wbu7Tr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E51A1F000D9;
	Fri, 18 Dec 2026 23:37:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797637043;
	bh=kMGlDmP16gZIhHKonfgtrkW8XyxY0WIjE/qulG3fOSM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b1Wbu7Trqf9qsbF7oJIlrQwv0YOMEfnmBKpe8aLbFGNjIpIeJJ+Wn1CY589PnDcKG
	 aKQYnaZ/XToS+ugLck0jyPsaOUxU/03MmQCUdX5ljWEt5R8nrLoYomnpHSPwn3lIR9
	 KFEI9nyePwjAhvJ/IKyoVWiDXqc4bEjm22W7ZYOne2V7GZr4Z5Al4w8dXKGteciyLC
	 DNhhtRNBdQgyJtpUp6eRkL7YOYF4ERuTeaRVwsU06urTfelmOZqQ1ukJ+kEvUfKWEt
	 mnVB7YnAqFghfVTKG127iIECb0TxgMXZIy2wBVZmtpa/vInmEOvSVysVogkhVscXBS
	 JXh5p3rA6fTnw==
Message-ID: <sashiko-outbox-278814@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf machine: Account for arm64 leaf_frame_caller in
 max_stack limit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alireza Haghdoost" <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261218-perf-arm64-max-stack-v1-1-3fb0b5854075@uber.com>
References: <20261218-perf-arm64-max-stack-v1-1-3fb0b5854075@uber.com>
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
Date: Fri, 18 Dec 2026 23:37:21 +0000

> From: Alireza Haghdoost <haghdoost@uber.com>
>=20
> Prevent arm64 frame pointer callchains from exceeding max_stack when
> the missing leaf caller is injected.
>=20
> thread__resolve_callchain_sample() caps sampled callchain IPs using
> nr_entries < max_stack, counting non-context IPs (ip <
> PERF_CONTEXT_MAX). On arm64, perf record --call-graph fp records
> PERF_REG_ARM64_LR, and thread__resolve_callchain_sample() injects the
> missing leaf caller via get_leaf_frame_caller() and add_callchain_ip()
> without counting it or checking max_stack.
>=20
> If leaf_frame_caller is injected before nr_entries reaches max_stack,
> for example when a sample has at least max_stack raw IPs or injection
> occurs at the max_stack-th slot, perf script --no-inline --max-stack N
> can emit N + 1 frames.
>=20
> Count leaf_frame_caller and break when nr_entries >=3D max_stack. Defer
> counting chain->ips[j] until after it is added. Since leaf_frame_caller
> always precedes chain->ips[j] in both ORDER_CALLEE and ORDER_CALLER,
> this caps sampled callchain IPs at max_stack in both modes without
> dropping leaf_frame_caller at the boundary.
>=20
> Fixes: 32bfa5bf71db ("perf machine: Add a mechanism to inject stack frame=
s")
> Signed-off-by: Alireza Haghdoost <haghdoost@uber.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-perf-arm64=
-max-stack-v1-1-3fb0b5854075@uber.com?part=3D1

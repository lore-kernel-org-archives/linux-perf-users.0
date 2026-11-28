Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795872403;
	b=joJuIP6fCBJG5sTkYrwZ6isjoI0dafyiR+J9JncDM+jIY92RWwJ7uY3UQCr3Idneh6DM
	 hWY2mxZOBc4Ff1xKhYM0haWknzovHbV9AySOYjR4oVLHY5xzpw3qoX1K6kwTLWzAPgtYG
	 XSnU8EGKjmJmb8aP/eFTuXsolL/uflbUCppWoC2oSxHXO93gRET2JsLpnl4byuYNXaweX
	 IbbJ9YIKbDBnPQKNOLvu5mhSUP19JC1aq3biUzu6EsqU30Eedpag6jgGGiT4ZEaZbmwNW
	 DwzAkWxuQqGgdHc8URxo84WqVIOEIJd62drWgCYb1iK+MX/YwN+o1TK6f1Pb147DUEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795872403;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=s4z1l+pd+/8BNDQ5x/6Aj80tpF9EfGrOosQuiiJCN/Y=;
	b=Bh09wg1LE2oNj8DUnMmA3jeNQFYNxBd7quZvgRgHbGpMCpcAWDGzhCn1wKwg+tngSnpK
	 M6ne0/kzajqgmFch5qRauPtHS2Gt9qppaeDxm7hoziPxg5HOwcd4tLp+iLtxNThy7sao3
	 jL7huI+La8JxiadZ+1P1EnPyOGrWWL/8WSh+nJiuGE1aqiSzQbjVEzed9bXIvhrHK3NJh
	 Nhw8JKR3sd4Dc43fUVOiJlGcV02aHXJZ8EY3BOQc6TLkyMruleqxuTQnI8jMxnY6vRc7o
	 XxTUpbjSAud//ERnVKAfaf4lb05amIptz6+vpYouHzbj4qkcLh30sBWqq5ukyMXuZxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dVP8UpTL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A26CF606A31C
	for <linux-perf-users@vger.kernel.org>; Sat, 28 Nov 2026 13:26:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dVP8UpTL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 212011F00893;
	Sat, 28 Nov 2026 13:26:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795872403;
	bh=s4z1l+pd+/8BNDQ5x/6Aj80tpF9EfGrOosQuiiJCN/Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dVP8UpTLeD87wBoB/MgeRVfZH2q14V+8cdEwq/WlevW7a+LXnVb8x7i+ee53SOJf1
	 jBAPwtK2QiNkziefOHCN0yDbYxSc1NydJ8CRkaVwSaAtWHDkK4RcvBBlPHBYCAB1qO
	 4j8MqBT75fod5LwUfJU1vSo12hPnVso02KBqmP2HbTLACuRQEzckluPmwd3KsYXf3T
	 fZgDBi79FDyttbkn//RI85VvGNbW2f1oat2/NbEmPH9pI+t9tq9T76/CpV64geAGuK
	 0LhC05xElEAWaGyERKFpvtqEkPtaonu1k6VkGK/toCOx02wvOozLmkhb0idZR7/aBs
	 xQyiOu8UGHbkA==
Message-ID: <sashiko-outbox-238722@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf: tegra410: Fix CMEM PMU init error cleanup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiangtian Feng" <jiangtianfeng@linux.alibaba.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261128132334.2245174-1-jiangtianfeng@linux.alibaba.com>
References: <20261128132334.2245174-1-jiangtianfeng@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 28 Nov 2026 13:26:42 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

> If platform_driver_register() fails after cpuhp_setup_state_multi()
> succeeds, the dynamically allocated CPU hotplug state remains registered.
>=20
> Remove the state before returning the registration error.
>=20
> Qoder, an AI coding assistant, helped analyze the issue, develop the fix,
> and draft this description.
>=20
> Fixes: 429b7638b2df ("perf: add NVIDIA Tegra410 CPU Memory Latency PMU")
> Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261128132334.2245=
174-1-jiangtianfeng@linux.alibaba.com?part=3D1

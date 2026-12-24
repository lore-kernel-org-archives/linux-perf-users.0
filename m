Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798098134;
	b=qoMS0KHNjkt/KMyyn+JmvNRMEf4k8Q863QzMaMQH3Z6Kj9qpqfROLj0enfISUzUdeG37
	 9+u/2/HIs/P083hsx5oveklUDzffWpMqWs8iEXlNJ8fyc0bbABQHiEWPtPxPlmicIPLNy
	 qQAMT3zSChAHQf02a6WD8VvVkGiDI2XXw37fowjC94XQc0tP2W9a9+CEcW39rZ5TOgdnb
	 0Xunp4ws+7PV61cNO98vPlieo9ShyttTQieKOQYfn8HNONEGZ0CTBLwuYqQSlc6tAHGa1
	 F/NzCk/SSxHBoGa6pGua9jtkxOlNiWwRmlg5jN/Nm932qa1a6V5+s+Z/QDfHI26mwig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798098134;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VPclHjWwbF5bEbq1uHu1JylhOX6eblP7kE3+AaeR8VE=;
	b=kn9m4pO7nSWf///OiSY1vMziyEkwBXWv2mlHjOjajK0yAS6yDBmQEHGEgMqsxKGUZlfk
	 Bk/SQ55b8WOIXEDBTV3R4lGXmUFvWKSFSF7F5hO7vJTPcnFQ6Ed1ZphVQzY/Hd2Z0Do01
	 dx/s3wY6YXxgxke0VBiVb497EiFWzPXjBujoUZ5nSPiQ1B8n+UoWi139fDXcSg9ooqfG7
	 LaWW8fxKnsimVS3m+jCZ4wte5VfMZW966stfp5l9mXYo3M3jiUcZtHe6g1kqsv9vlu+U2
	 wvRLv622IRbG0ODGewAwzX0T5GU02h1AHAQtczArAPXa9D0ryLXQREnEKw/qAnq3jZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CCq1pkr2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F465606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 24 Dec 2026 07:42:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CCq1pkr2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E0FE1F000DA;
	Thu, 24 Dec 2026 07:42:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798098133;
	bh=VPclHjWwbF5bEbq1uHu1JylhOX6eblP7kE3+AaeR8VE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CCq1pkr28AXprevCWw+UD94borVxw35HQIeIFu22JgQrcCBxXuxxRSBSJEPJZF1U/
	 ZAAhKDwb54x3jbm/y3CoyDLaAVMRLoV8+A6tAPJg/C/vGhI1la0N5piTjKxLMw6Ds2
	 C1k7zbQ/IQa42RFThP+8hV/IqNx9zEfstth23oWRLP3U1t0gWMrBS14HOTOIgIpzME
	 zkaBolh7aeRm7zdlUhRxLqEYXNz99R5OcH2FHXmnYguitzMHD7uAuPJL+63o1Vr8Sw
	 mM4N9wWfI9pFWTdY6cIcf3BlyDxfAullDMAfznxIZWZenr9YK4sRXplQyCvwSl+0qh
	 gwwIAUZxGoytw==
Message-ID: <sashiko-outbox-287018@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] perf/arm_cspmu: nvidia: Reserve TGT address filters
 at add
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiangtian Feng" <jiangtianfeng@linux.alibaba.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261224073437.2881390-1-jiangtianfeng@linux.alibaba.com>
References: <20261218060817.419180-1-jiangtianfeng@linux.alibaba.com>
 <20261224073437.2881390-1-jiangtianfeng@linux.alibaba.com>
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
Date: Thu, 24 Dec 2026 07:42:13 +0000

> TGT address-filter slots are allocated by set_ev_filter(), which runs in
> arm_cspmu_start(). The callback is void, so allocation failure only clears
> PMEVFILT2R and returns; arm_cspmu_start() then enables the counter without
> the requested address filter.
>=20
> The existing validation does not preserve an address-filter reservation
> across stop/start. Stopping an event releases its slot, allowing another
> event to consume it before a later restart. Since set_ev_filter() cannot
> return an error, that restart can enable the counter without the requested
> address filter.
>=20
> Add optional reserve/release filter callbacks to the arm_cspmu add/del
> path without changing the existing filter callback signatures. Reserve a
> TGT slot in the add path, where an error can still be returned, and keep =
it
> until del. Store the slot in event->pmu_private so every start programs
> [ ... ]
> Qoder, an AI coding assistant, helped analyze the failure sequence, devel=
op
> the fix and source-derived state model, and draft this description.
>=20
> Fixes: 3dd73022306b ("perf/arm_cspmu: nvidia: Add Tegra410 PCIE-TGT PMU")
> Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224073437.2881=
390-1-jiangtianfeng@linux.alibaba.com?part=3D1

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253406;
	b=Z/0bUprbrJPXBX8Wfhjo77QwdjBzHQONTdmL6bgY+BnH/8Q/0lecTyTRzD9OP5ag8qEb
	 riZjyAybC84UpzxwKely5oP2QKswjOYOOKZ0P9kvuAvw9TwMTyq+YfkSCmv598Td/ocmd
	 BOVI+UORRil2Ad7ys1sJgvnFZJE/ZjaJfbsQymZ5kTepUb3IEzT+abOk61RvaT6vd+2/y
	 4c9GKW2+9jrTVI2IZ9BQHXsuIVXGiTY14ESwdApiwD4BAtRdtfRjNBw3tNED0ru2v1NiW
	 83Oc+NUJAtTLrI1ZcO6jgutgXGyDpt9kvtk5nMWkZ6c5Vt/WsvdWEaEVe1eLGoCRw5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253406;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WjZDVe2YifIAJ+J3SJ9dvT+xUZziNYxgBE/Wj74w17o=;
	b=c7Au7DmHFlSPOMUQobEsWOi4O15DSfukLJg6S2BC3O8aP/zS2RLc5xrTtELq+Mw8MZEk
	 ZJVjP7YOsvTtLKYmH++JTLoS/8JGh8xD6HpaWF1twOwdhNnHMeT8DkNMLxZTolcW2/2Nx
	 JKMGkQ1A975wQOKXdr7508reiIedVep0Hc82+b1jl5aYCdDnYjh12B1Da2wdNXtaWvi3e
	 6pAgxAKx9rJAn8AAkM4JaoRk7fJMSyFM5DOaa6TWF6bQHIEwJBoooQ+kLiben0Vik8I2h
	 HS1KQQ7ylqTR42H6VZkWYFSzpSVJJ8UU0NoNa2JSKQKURO9X+ttqLjbVdA1ZT6wArsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GpkSmahb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 170BE606A32C
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 13:03:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GpkSmahb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 943671F00936;
	Mon, 14 Dec 2026 13:03:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797253405;
	bh=WjZDVe2YifIAJ+J3SJ9dvT+xUZziNYxgBE/Wj74w17o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GpkSmahbCZM7ZsN6VOcJAFYznMtklnNGBIcwRQieOHNUKKNfa5dzmo6D6i5rVuGgN
	 a3qucIqDTzCY9GX1VW15QLgLNuZVFICTK8xaE3hHSadB5/Gped/GXjI/dMAkOEI7lA
	 OX09FUXwpfvkRZULdpeg8VKKs5SZhlGrmtP+CMXlQqotb+FYLRNJ8YkJqecCtxU0xH
	 4irTQQMN1heYZPhYm3YUfwr4Igt8p2Z8vZVUpvVtR0Ko1MNNOXwZ5pTQVpLutVmtsK
	 5rmwcHVNbkLH2/0hg9wD01ry276V5aPO3qMOSX6OfLgelX1uZHvox1ylqgA1KU9lcs
	 OEXwXjbMEesPg==
Message-ID: <sashiko-outbox-268545@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf/core: Fix missing namespace and cgroup sideband
 records
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qing Wang" <wangqing7171@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214125223.3150-1-wangqing7171@gmail.com>
References: <20261214125223.3150-1-wangqing7171@gmail.com>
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
Date: Mon, 14 Dec 2026 13:03:25 +0000

> When a per-CPU event opened with pid =3D -1 and cpu >=3D 0 requests only
> namespace or cgroup records but never added to the per-CPU sideband
> list. It therefore misses those records.
>=20
> Fix it by adding attr.namespaces and attr.cgroup to is_sb_event().
>=20
> Fixes: e422267322cd ("perf: Add PERF_RECORD_NAMESPACES to include namespa=
ces related info")
> Fixes: 96aaab686505 ("perf/core: Add PERF_RECORD_CGROUP event")
> Signed-off-by: Qing Wang <wangqing7171@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214125223.3150=
-1-wangqing7171@gmail.com?part=3D1

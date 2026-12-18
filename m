Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574467;
	b=f6vofvsJI25iNCRODQDikemIGjVrFq6Y83yLxi05uINgW1Fx0Nqsm2AFvZiL0WhGhq8s
	 TV62DEWKB52fSFSJ55B72QaA3tBJJ90za90VKTNnztZLJZDNY4E2cRaIYeEWsgBCcdpUZ
	 t+EjPA/8CBQL6re7hgSWTSrDcVkcz728r+xeqaJ/+HLvhuaMyWfHgAj1OyAwGRju/ex9U
	 xRUtoDe11BMtlG/A659HQqk2u6YGukiNJXisZVOS9Ww4uEcln9bq8M1ui1zAJjtDc+HUt
	 0zHGzfIrLWVKYgoJNtOXkboKw46k6xx0d46k2wbht0s0pUXOJ/+z/E0MXMJbfkxxidQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574467;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=p6DYsphSj/PrDp5mG95O1i2uSzYO6h6U43T3M8U+kqU=;
	b=jLVkgnD8nfXvLKB6uPqqu4HiUqNCdBXRXLiCc/8krU/7rqEE2Me5xBelzWlKjb50wDzn
	 4caEOrsDovjncDRRAmo3audhX75RgZ1vyFkret//P29M1snwvfkKeduFqKDUzeY6y4tkk
	 8bMOKGxzRoV0TGC2SEX97U0mm6hWYsrb9Dy33zsoGMs5Cmep7wSlwQt5XB99rzP+GpgHb
	 tikVHeBEl/AltR9K7PWg46wCaFy3arBfXJVHgrqDd0l1qbliX44rTRcdrohjdNKNlLs6g
	 wHXAJNjGZveafda/+yXAm2yTeJ6w8cSgtbI/1brT2KYnijGVYuts7VJqcNtrZW4q5Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=loLOOH7c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6DBB606A697
	for <linux-perf-users@vger.kernel.org>; Fri, 18 Dec 2026 06:14:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=loLOOH7c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A8791F000DD;
	Fri, 18 Dec 2026 06:14:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797574467;
	bh=p6DYsphSj/PrDp5mG95O1i2uSzYO6h6U43T3M8U+kqU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=loLOOH7cWu8sZ0ANsVn2gFX97v8CdZ/RF+3jgsvu2La5ilUXmtwZ74XhP49K28OZQ
	 bpCx94SOW3F2+CkvSt0QB1welP3glHQ2fnBjYjC8C9DLGE7rOeOTQ6kkQ2+KEQ6uj2
	 cnrrugkQmvw5aOdG4fdWvPzky6MH18ip8xwe2+wIMYJw4dkvSJfVgF8+9KaNpwgVur
	 706+mB5fOPuJKDZ3Qy/xHr9FV7G8MVHYiw/a5mNu3m1AQCxQxmu771I177p86iEdiu
	 t2UBgsczanvd/OzNS5UbyyiljwU85J/lh5YlFchSAdYzrTXvpXd2M6T3QUE1Ogh9T1
	 8XZTCdV8C5w8A==
Message-ID: <sashiko-outbox-276808@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] perf: nvidia: Reject invalid CMEM event config bits
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiangtian Feng" <jiangtianfeng@linux.alibaba.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261218060755.418936-1-jiangtianfeng@linux.alibaba.com>
References: <20261218060755.418936-1-jiangtianfeng@linux.alibaba.com>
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
Date: Fri, 18 Dec 2026 06:14:26 +0000

> The CMEM event helper masks config to its low two bits before checking
> the event type. event_init consequently accepts arbitrary upper config
> bits and silently aliases them to a valid event; for example, 0x6 is
> accepted as event 0x2.
>=20
> Validate the raw config against CMEM_LAT_NUM_EVENTS before using the
> masked value. This rejects both reserved low-bit values and every upper
> bit, matching the sole config:0-1 event format exposed by the driver.
>=20
> Qoder, an AI coding assistant, helped develop this candidate and draft
> the description. Build and source-model checks are not runtime or
> hardware validation.
>=20
> Fixes: 429b7638b2df ("perf: add NVIDIA Tegra410 CPU Memory Latency PMU")
> Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218060755.4189=
36-1-jiangtianfeng@linux.alibaba.com?part=3D1

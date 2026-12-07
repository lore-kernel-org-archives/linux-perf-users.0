Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647897;
	b=k8GyRSCiMBK6FD/XPArnOoakAvYETQBmknw2SzCEpK8p4jwfAt+IJcv+lcf26ulFqXsj
	 eAyV8RqdXFM5dS5Ku4mKKamNmWtpcS2pzL5Lim2iqaxB88OlyGueqej4mhpkp+FTFiwKG
	 mHzM9NSF4m9ZdLkcUImrHiUVyJhWdw4K3aNNJUo0kqc+qYOLKAD+4efDG21ht3IRe8UTi
	 +5bPD0M7DwGs2pO5Ehjv0J+k+7MwQy+4l/chZ0M1Uz+ztJxf6dHYZRA871oaZagrBfMKE
	 /Dy2+i3xdm3g0keOC274O1wf9f4YV2ojcrw1EcqlEf7IJtZD9Fspfop/QHK8kY8ixHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647897;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=beccPbO57Zv285PdkEiPO947lSJNj4CN4x20/2BjE9w=;
	b=gQVpaVrQKfHqpAxy9X+LJ7+RI+PntC1CSvJKwaUFUTI/NngExPgc4EHvI7ffYjkxdBv4
	 BL8FZY6lajpoLBH7vom1MPtSazY9prtHyso5SpF6tslxHEdBLauZGYFlQ9l8jXbMxvzZy
	 NO+AWIzrJaDLvhmUt2jPjC7S+YP1gCP2bxWjVk6+KDIDY3AQSnMk7QnsMRL5yFYRwbbLL
	 ma525UhBv3eIv3zGtd2lAl7TX/3cBde5CScH9mp1n1ZwdyEEccooY8Xjq1FyM7N0tv154
	 fiO6etYJTNAVarzUR3ognVHQ0YCcaNefbCultHTjJQcBP2vo0zSvLM+cfDXCFvK7jYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C4BBs5gc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24C78606A31F
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 12:51:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C4BBs5gc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 983281F00A12;
	Mon,  7 Dec 2026 12:51:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796647896;
	bh=beccPbO57Zv285PdkEiPO947lSJNj4CN4x20/2BjE9w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C4BBs5gcB8jBHARx2thFJPh2I9m5fmqG3KzwD1h9HUKsP3Ktjf0riTCatUa+M2fMi
	 GGtGvGY8ITQaPclbCoNarcf3b9ID7s/SyJjTZTnKC85L5qGwHz5+mYNe+HZcbHV5+t
	 EKfNw/YJMsL0EOsXhoS+MuOVRwWl4p6OZqHiK5dJ5pDKezpyLcyDHtDn+sBcnnfKTh
	 +X6W9n+nLkbehdUqXZ6CVEUKcRMPumEeVMuMtT+cjXSnEoS2cG+2c42jI/xA+cpeHM
	 aYhxxKKxL4qimlF/M7cdoUPCIzzlDKWNHAkEQWmmJYPfpMPy5Bvz/jiSxnqF+6HQj6
	 jaRqMb7zPEtNA==
Message-ID: <sashiko-outbox-254055@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] perf/arm-cmn: Terminate the discovered node array
Reply-To: sashiko-reviews@lists.linux.dev
To: "Leo Yan" <leo.yan@arm.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261207-b4-arm_cmn_fix_node_sentinel-v2-1-a0214c47d880@arm.com>
References: <20261207-b4-arm_cmn_fix_node_sentinel-v2-1-a0214c47d880@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 12:51:36 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

> Discovery writes a child's type into the next free entry before deciding
> whether to keep it. If the last type written belongs to a skipped child,
> the entry retains a nonzero type, so node walks can run past the end of
> the array.
>=20
> Clear cmn->dns[cmn->num_dns] after the resize attempt so that node walks
> encounter a zero type immediately after the last retained node.
>=20
> DTC0 uses only one of the two entries reserved for it, leaving room
> for the sentinel in the original array if devm_krealloc() fails.
>=20
> Fixes: da5f7d2c8019 ("perf/arm-cmn: Streamline node iteration")
> Signed-off-by: Leo Yan <leo.yan@arm.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-b4-arm_cmn=
_fix_node_sentinel-v2-1-a0214c47d880@arm.com?part=3D1

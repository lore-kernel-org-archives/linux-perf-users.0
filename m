Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797670829;
	b=DD6mNC6qyuqWszu3aJvG91lMWhKTaY2iFqiGsAM6fciw+s2DnTKmW1pLvPzQkm7sD4s4
	 MP7qmjImMcnMc31pmuTQgUXjnbAXlSHqXI8+/s3grbK1YNPlOsql0gnfEGoqVGXDdMGVl
	 NJeRejx3TBP/uXs0MaePm4KMrj0DiS/Fxp8RW2zslwoWQ0H7QkIgsZMh2TFHZEM4+cOYF
	 t/MSgbWE2uxJGpfF+hYJUQm+xvKU+hkSoJ7s7/v+JlnFIGtCea3eKu2kkIKsm6yKpiXjl
	 1XngN76Wo4PtWEFdyA3Bmx4rWV1MIc0ezWgqax6k7xhRTI8bqEp4o2P0JcFEFslfVLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797670829;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IxwKG5BwNuhcO4QC/oFrVSttXbTMsQ/xd4XtlCWc9Ak=;
	b=2/0xvY5U2+Uia2bo0Iaj09LhbYMOfL1DQ35I0IF4u2wMNlN48pmhM5HBeq7nBNRU39he
	 25aTEqSQL2VRATPrvi9NOaf9xbND0BlxqzyGwtp51bzGA+zHK9riO6M6TsxXfdZGQq1ui
	 rnxYH2mRz9Ij7dLjGlHf0ZJzA9cgo/aZ0XjDO3/kSn3kyuVpJjOHeIbdbS2JuZDE6zBem
	 VkUBnHrjvZ32JM5tGuWq4T0gBFVLAMRRNBr3pg0NBrU7q5AoUT4irvNaijj2vfrXAjyFV
	 6lVa/PlcUfPkr+nRT2l7FtfZPMGpDmI1VQBwZOx1UBWbAFj3fEoOgZkwrNbKAh3nOvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rhx64UZ3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99FB1606A32F
	for <linux-perf-users@vger.kernel.org>; Sat, 19 Dec 2026 09:00:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rhx64UZ3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 648CC1F000D9;
	Sat, 19 Dec 2026 09:00:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797670829;
	bh=IxwKG5BwNuhcO4QC/oFrVSttXbTMsQ/xd4XtlCWc9Ak=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Rhx64UZ3l9YfL79T4z42qN2ued+We0THg9RA4UWwhTvOxOxraRH4PXEHWIpVpWe7+
	 gs9Rau0S6b5jUsycYLyCDJhTy7fAmZislq2GYA78vNiCur/1mhAe7XsqtA0ggx7nX5
	 f350ELADKfi7KHhycpejVYs2X2wtmf2omCMsgC3Z4HqJHsH7P729jUPw8wsW2Sc3Nx
	 La3YduIdEbbv34jtvTFTXxTa0Knwa9Q8rvlHdE7o87pRFeDxDMQ1Q+EPE3WKKnkXSy
	 QW8GAcy3yt7g7HgyJHQxOi3+kVkf8hbJRokvbfZk8GnAO8ux8EOtgDuXjo73ZLtbhK
	 HXOGfjqkaYqDA==
Message-ID: <sashiko-outbox-279248@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf: arm-cmn: bound the DTM offset of a watchpoint
Reply-To: sashiko-reviews@lists.linux.dev
To: "Liu Chao" <liuc63@xiaopeng.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261219084644.1667953-1-liuc63@xiaopeng.com>
References: <20261219084644.1667953-1-liuc63@xiaopeng.com>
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
Date: Sat, 19 Dec 2026 09:00:28 +0000

> For a multi-DTM part a watchpoint event selects the DTM of the port it
> watches with the wp_dev_sel field:
>=20
>     if (cmn->multi_dtm)
>             hw->dtm_offset =3D CMN_EVENT_WP_DEV_SEL(event) / 2;
>=20
> The field is three bits wide, so the result is a value between zero and
> three, and the offset is later added to the DTM of the XP:
>=20
>     dtm =3D &cmn->dtms[dn->dtm] + hw->dtm_offset;
>=20
> An XP gets up to three DTMs from arm_cmn_discover(), at offsets zero, one
> and two, depending on which of its port pairs are populated.  A device
> selector that does not name one of them steps past the DTMs of the XP
> into the neighbouring ones, or past the end of cmn->dtms[] for the last
> XP of the mesh, whose fields are then used as an address for MMIO
> access.
>=20
> Refuse a device selector that does not name one of the DTMs of the XP.
>=20
> Fixes: 60d1504070c2 ("perf/arm-cmn: Support new IP features")
> Cc: stable@vger.kernel.org
> Signed-off-by: Liu Chao <liuc63@xiaopeng.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219084644.1667=
953-1-liuc63@xiaopeng.com?part=3D1

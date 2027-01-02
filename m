Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798899235;
	b=HCBoPoQ0VV0ry+IOPmE3/UaR6cRXihLsfkKKvua/o9bvZ1MKVBGzhrDllX5K5o85Qh3C
	 awhmy1dDVaeqnd9qCr5cm+pMI/i9hx0meIS5YcaLmQszOj24eCRiA0Q62dpx+heTJPc5O
	 uTK5lfF132geoe5Rn40zZ0u+k+FrGxB7qFHPxeTZ9LxXNfer46i3Hqux3R03/D5nGX0+d
	 8CkdZO/prbRoaRB1nZ31YCM6fV6F7EvyAADqyTWYXT7RA+fC0rsWX15r8CeJWWXGU0Vs3
	 rNEVjnRCl8wvkuioQm7zxdsxGw+ZQOWulhr8NFCkqB/AS9njfgAKob0+vzisYJB23DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798899235;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TTWgm+er1Rw8ssFef3AL4G4tZqujrSoABd4FPwlHEaM=;
	b=ZI0KPclLHF2F4AFmHxf0AtaDBeq8mpBLX+KZgkkwdxkAlwgXQL2TSSFrINR/U5a4VOlv
	 B9vdQ63paWY7C+dpqrSjl4R6AtEEMtG801Sv1VJlzdp8M4w2BazRvF5QKXWdwaEwYA2Lh
	 DDcuk4Oen6znznMuwFakXjq7v88r1ae3qjAe9MOApOS04vnOIiB5gaXrZYbQY23BOmkxW
	 tZqMOJN9U6qzy881AbHjMa+rnRikmnyn0zulLwRCE4cq9lnsbymVG4guucVbE+AdICL2x
	 li09ujyNxbzmM7uvcg8VFhiDfsTiduzyEGIijjc529kmcGsKG70DGYXltHMRMO5Oevg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bDXALNLK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D101606A687
	for <linux-perf-users@vger.kernel.org>; Sat,  2 Jan 2027 14:13:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bDXALNLK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 160DD1F000C4;
	Sat,  2 Jan 2027 14:13:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798899235;
	bh=TTWgm+er1Rw8ssFef3AL4G4tZqujrSoABd4FPwlHEaM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bDXALNLKmYhDu56BdRpy9It5dJF6JleRz2wdaxc8WTXGytDNOziJHnKrwXNkszn1l
	 lYUZMXkmqcZTm4BhQegalxe2buRJ8ZPGC4VvuJDpR8xABWeS322nV4WqyHsRezNkz1
	 bjuvn2faogGTjmjYf7S3PGfoAvxA5omxPKTddi39gfcUCgCTvEKB8Q1446AqbW8d1A
	 ya1GXupr5npij9wxju7IjYQEy0vxwYGTZAvwH49YjYewTwGpRtXvPuZgNiPJD5PHGB
	 Xe4+3+7eqAF8XJlWlGLsXCeJsEFf/uLp1RGjK89kLsH5WCNLD6EKcj06mGD6p3+Yq0
	 xsMJjfqiQeMaQ==
Message-ID: <sashiko-outbox-295513@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf/core: Release aux_event reference in _free_event()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pavee Zheng" <pavee.zheng@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20270102-patch-fix-perf-aux-event-refcount-leak-v1-1-27eab4f412f7@gmail.com>
References: <20270102-patch-fix-perf-aux-event-refcount-leak-v1-1-27eab4f412f7@gmail.com>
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
Date: Sat, 02 Jan 2027 14:13:54 +0000

> From: Pavee Zheng <pavee.zheng@gmail.com>
>=20
> In perf_event_open(), when perf_need_aux_event() is true,
> perf_get_aux_event() takes a reference on group_leader and stores it in
> event->aux_event. If a subsequent step before perf_install_in_context()
> fails -- either exclusive_event_installable() returning false (-EBUSY)
> or anon_inode_getfile() failing -- the error path unlocks ctx->mutex and
> frees the event via put_event() -> _free_event().
>=20
> Because perf_put_aux_event() is only called from perf_group_detach(),
> an event that fails before being installed in the context never drops
> its event->aux_event reference. On exclusive PMUs that support AUX
> sampling or AUX pause/resume (such as Intel PT with attr.aux_sample_size
> or attr.aux_pause, and ARM CoreSight ETM with attr.aux_pause), opening a
> sibling on the same PMU, task, and CPU as the group leader
> [ ... ]
> unconditionally dereferences event->ctx via __get_cpu_context()).
>=20
> Fixes: ab43762ef010 ("perf: Allow normal events to output AUX data")
> Cc: stable@vger.kernel.org
> Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102-patch-fix-=
perf-aux-event-refcount-leak-v1-1-27eab4f412f7@gmail.com?part=3D1

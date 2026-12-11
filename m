Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021530;
	b=pY27tuO2K0uO5aCTj/XM+uBY9SObf4ZJmjwMQ+67bdOX+W34ZJj/QOjxjHPh5VbXev9g
	 Hr+WPpfmiDgg/YZU0L6uJrf2Tauj3/ZDUattjmip3UPo/yDU4PLv2KZy9s8Ux+0G9sL5i
	 PbRAxzGxipzxabf1GHyBL0OFGUweEvHfSoDpkbTRWFA5rI18jiSzn0kdIskHue2ItZfTE
	 bHCITqGrfCwwtKg2AoUbqQ0NLG75+MmHUE8Pt0SPz/N2y3Ibk7m341VpwawWFZsIgd5QT
	 z/pGi897okPw/oR2KVJkT4vhJSfT9bTMlh4+6v/Vh8VR7sVKUD7tf7wkCCxDMM7OY7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021530;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lTbtZyaNiDPGfVOPzjcT5pd5jLwv7f2iKIG1P7EPsYI=;
	b=KSF57RJEF/Pfjva5i43RhJxvGYzTC30NwPPhWqyfUTJxaktkmD5cpV1szCgmpjCW2uNp
	 6kYqkjDo6x30uh8vUM4qnIz0aS2VwMWPWs4chPm5M6+oTcRoIUM2pUyTjG8Z1b0mxXhbT
	 8v+UDPzCbS+886hu1bQzINKKH8VahvF2EacJZNf3gD8DQNsBu+30kuNLX+kSNxOxvEAsF
	 d4sSL0PU5ryU7bV1YOiW7sDZ1oJoujDCWz3JyQ4sHPGry2DQAH4l2tBOhi3k5FtWatEMZ
	 4HDaVPL5PpcgHWYASL8ay/wyUBOKQLDSUMnJ17/jHQVl75C+b4K8lt+Ih9uDMBpGrww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OMnxLlhc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 130EF606A33B
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 20:38:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OMnxLlhc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D08741F0156B;
	Fri, 11 Dec 2026 20:38:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021529;
	bh=lTbtZyaNiDPGfVOPzjcT5pd5jLwv7f2iKIG1P7EPsYI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OMnxLlhcuXlVKyowUkdMM1MRWOEJ8I1iKf8Tui0TeIFigzvGMp/pjbmGrDiL7aLGF
	 qH+Bq2DsctYGWv/UX0qRfEfX11yIQMtlNRfPssBGKcBxb6lTPB5iNNendSY++Gp3bO
	 8ZDE7z1pQiiAcw384B210IWrZ7CqMBCb+xL1EJq6wrX4a8yxvdytGZtEklM3EcAEsL
	 y3baizm5smm+LtWcywnqiHWV/pzew+QD3ChP1h389twp2EIZECEmKIQCjG8cAueXNt
	 og0tDGYuteVGjylnR1JGdbfjmhosK45ED0zR+du8Pn1vjtGNFuotuBO1iZml0jRHLA
	 BCoeTH4xepvgg==
Message-ID: <sashiko-outbox-264563@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf/core: Account perf_event slab allocations to memcg
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261211202740.3666088-1-irogers@google.com>
References: <20261211202740.3666088-1-irogers@google.com>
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
Date: Fri, 11 Dec 2026 20:38:49 +0000

> perf_event_init() creates perf_event_cache without the SLAB_ACCOUNT
> flag, and perf_event_alloc() allocates from it using GFP_KERNEL. As a
> result, struct perf_event slab allocations are not charged to the
> allocating task's memory cgroup.
>=20
> Because unprivileged tasks can allocate struct perf_event objects via
> perf_event_open() and multiply them across child tasks via event
> inheritance, leaving perf_event_cache unaccounted allows a task inside
> a memcg-limited container to bypass its memory limit and exhaust host
> kernel memory.
>=20
> Pass SLAB_ACCOUNT when creating perf_event_cache in perf_event_init()
> so all struct perf_event allocations from the cache are automatically
> charged to the allocating task's memcg.
>=20
> Fixes: bdacfaf26da1 ("perf core: Add a kmem_cache for struct perf_event")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-83d96148-5109-41b8-9975-d17680148=
a68
> Cc: stable@vger.kernel.org
> Signed-off-by: Ian Rogers <irogers@google.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211202740.3666=
088-1-irogers@google.com?part=3D1

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117689;
	b=O0tvk9if5qKENG1cw94j+wWBp1wOfDrHmHu1dXWGiWITaz4bbOsx4uMR3Ol6SWkubp6+
	 +udJ9EH913MednwiSNeYA0GGbZVSjP0IRp4nEp2jwwtyqilJYZyb2xLTqILhOz+B5Av4V
	 cA3R3ccoVZWjVulkboivVXq3Qzfn8vVgVqrFXHcgpM4ZFUV0vQORY6r8K5DtlOLxvHVz1
	 AYHRbA7dHECTKyoxk9RPzvorWmKP3ItBqhmlmFnsYthukcok/WcmgA+YZz5iLkWVaVfZM
	 BDLS3DKFpFaFn+gOZNCVYAuX1qZy3fnmrbIAVrpj6Sc5/G9PIibWH3MnIY8jpKCZXXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117689;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5tQ+DjdYsHH/OGXRC/PlWLQP4xAwCKxmetKRFoAE2Z8=;
	b=WdTVf0okGUa7mGR/qIUq8ihFj7a27uPTS3l4KzSRdhENkwQ1qZ1gwHlSt1h4p6yIBJ44
	 boS4N8+p9y3iI6ubUpO+y1Zpds/HlHiesPs+PRQNGwRnqxXWUvR7fRUv7joaXGS2f52t3
	 0gYq1xNsEUT9tNGO/IT8JyKtHeBk3tX7MyY6SOXLIUJQoSmsIcpOLW9pa9lxbxLw40OwA
	 LV4XaFsgfbogZVqeryDLvPmNe2pNjY93R731kEi0e5Qk1Bkqw2HnOC8hLl4fd/j8I5MKK
	 lVqsN5rnxLE5KdfOBWDEAYgTrX4og0cg0c7O8Dv/TlZNj3HW/7HL9kcwYxpGe4LHj+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oJI8VRoB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B1ED606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 24 Dec 2026 13:08:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oJI8VRoB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CAB91F000D9;
	Thu, 24 Dec 2026 13:08:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798117688;
	bh=5tQ+DjdYsHH/OGXRC/PlWLQP4xAwCKxmetKRFoAE2Z8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oJI8VRoBVKQq8J02Jz76t+Jr7YKduqGje3xZE6l1OMfM+VyxZ1enLirb52TvuxMo9
	 MmEXNWeMLz9NbpzqjIaWrD8PYDYiAIIRNJ4cwQv7Z4SjlGcDlGMwNPNX+hfU9FOMWO
	 S7icaC9um/yluR8EY9UUeFMOUXabV8FV0/OlsIGR8utD2wItw+4QR7jVDupVRputYg
	 TL8s/hhG8lF8S20CGC3tJJIPURr+SDGHGAZBXnZKxy77sB12gcfkBkBzW8h9UMNTjA
	 SeSekrwKfvDaJtuzY3pDF/WsibqrseQleDGfARj0VnMWnkM7tHoBoP3OOpeJpH4FyW
	 vixIsPWABd99g==
Message-ID: <sashiko-outbox-287344@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf/core: Fix use-after-free of event->pmu_ctx in
 inherit_event()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?Sm9uZ0h5dWsgS2ltKE1hbEh5dWsp?= <malhyuk97@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261224125446.1463728-1-malhyuk97@gmail.com>
References: <20261224125446.1463728-1-malhyuk97@gmail.com>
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
Date: Thu, 24 Dec 2026 13:08:08 +0000

> inherit_event() looks up the PMU through the original parent event:
>=20
>   pmu_ctx =3D find_get_pmu_context(parent_event->pmu_ctx->pmu, ...);
>=20
> That event can belong to an ancestor of the forking task, and fork only
> holds the ctx::mutex of the forking task itself. When perf_event_open()
> moves a software group to a hardware context at the same time, it first
> drops the references on the old pmu_ctx and only later, after all
> siblings have been removed, sets event->pmu_ctx to the new one. If a
> grace period ends in between, fork reads freed memory:
>=20
>   BUG: KASAN: slab-use-after-free in inherit_event.isra.0+0x6eb/0x7c0
>   Read of size 8 at addr ffff8881015a8300 by task exploit/156
>    inherit_event.isra.0+0x6eb/0x7c0
>    inherit_task_group.isra.0+0xe3/0x3d0
> [ ... ]
> Found with an LLM-assisted code audit.
>=20
> Fixes: 4b9ce6719606 ("perf: Make sure to use pmu_ctx->pmu for groups")
> Cc: stable@vger.kernel.org
> Signed-off-by: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224125446.1463=
728-1-malhyuk97@gmail.com?part=3D1

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798384429;
	b=HQoNSLOpxWbbZdjkERyZlNLg2VtgLfqBUkJWVC3/lWZXzdh6Caavm+/6jsQSAGRrGbj1
	 Tq4popGRlFZrUc3dC+GHikUyC7/N85EiHzp+M/M/5w+nE+ESYFsjlCnLRCOyibiHmLngJ
	 VUN1fhq69OKXgxh5Uymj9UF2G0/AOKEFvNuV/iQGYTmIjIzgfkAjd0WUXF2gob/kZoOxq
	 YUAakQ2viMfq8vbBAdiUC3ypLjkjOv6LefTOeSDtmVew3tCpjDeWhbOwE+e9kU3QJBgT7
	 qkDkPCbeEYGqZEIrfx9WGVqi9JXc3Ff3L9h6G5ufx2Kg08zKfAdElZp06tZDUULvE4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798384429;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DVNcPwipvmEsjs2oHV6NZcFA6OcwXvIQ0bP7crTYZ9U=;
	b=1czUzEnrWAMXOD3K+RL/Ez6XKA9nxJurehctO+bsKOHzWCpYIbvFLRj6EhG+H5NDxQ3Z
	 acLL/Q3/sNYTh3xopMWNgPrurMkMrcKF1mvfiCdwFivQgnDJ2G6JQ9mtaBnz0N2A+9ERW
	 f1yvdyzZODq0BWgdRoXBIl89ZUFEPkiILHofOc9bdliBzX6EFw6KWUMiHjWJFVah+yeHY
	 KPgbVzsvxR1QGtSaaSVrlriutm+TqML6GhaKfkZ1Neiarwy4+Hb8p5ch4zXz/J2guTZj3
	 5vepYJgbBNWON6fr24l9h8XW+jwUYdTt06fyP0cMTJ5OrlRblSq5Af4o71/A+nUgucw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L0KppBlH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E77A5606A31A
	for <linux-perf-users@vger.kernel.org>; Sun, 27 Dec 2026 15:13:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L0KppBlH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 854051F000DA;
	Sun, 27 Dec 2026 15:13:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798384428;
	bh=DVNcPwipvmEsjs2oHV6NZcFA6OcwXvIQ0bP7crTYZ9U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=L0KppBlH+Tv0bTcYl5i8H6TkZa4fmM955Fp2rHo2Y9+1iAIU/Vg4eYkdPAWS7OkUS
	 JxjCxblbachwM0TPE8QKeE6IUMZ+7qflL01grMNkB0RrHBtAdjtDYfu+F/7UPpGZuX
	 5TZS4xD27HiHgRgceP1wDq5HNz7Osa/JDX99iK8BB/lOmRGYG0oYd1ZLvBnNEkef4w
	 K5LANYnCJ/wwFSbKs+2gKR4Vscq1KHVPdCDfCLmwGWz3jFWlZZWmo9RBe4HuwRthiB
	 2J0LPruE0gsaXGYtJkkGLuloHzsebPN1B7sN3Gwt+elsJmaqVgInDEl8LWV2mriAdC
	 mwBZY7UxrfyVg==
Message-ID: <sashiko-outbox-289634@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf: alibaba_uncore_drw: Fix shared IRQ use-after-free
 on error and remove
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cong Nguyen" <congnt264@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261227150151.783506-1-congnt264@gmail.com>
References: <20261227150151.783506-1-congnt264@gmail.com>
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
Date: Sun, 27 Dec 2026 15:13:47 +0000

> __ali_drw_pmu_init_irq() allocates a reference-counted struct
> ali_drw_pmu_irq shared across PMU instances, but registers the shared
> interrupt with devm_request_irq() tied to the first platform device and
> never calls free_irq() before kfree(irq):
>=20
> - If irq_set_affinity_hint() or cpuhp_state_add_instance_nocalls() fails,
>   the error path jumps to out_free and frees irq while the shared IRQ
>   handler is still registered (and leaves the affinity hint set on cpuhp
>   failure).
> - On device removal, ali_drw_pmu_uninit_irq() calls kfree(irq) before
>   devres releases the IRQ, leaving ali_drw_pmu_isr() with a dangling
>   dev_id pointer. If multiple PMUs share the same IRQ, unbinding the
>   first device also frees the IRQ while remaining PMUs still rely on it,
>   and list_del_rcu() is not followed by synchronize_rcu() before the
>   PMU is torn down.
> - irq->irq_num is assigned after cpuhp_state_add_instance_nocalls(),
>   exposing a zero irq_num if ali_drw_pmu_offline_cpu() runs concurrently,
>   and ali_drw_pmu_uninit_irq() clears the affinity hint before removing
>   the cpuhp instance.
>=20
> Switch to explicit request_irq()/free_irq() tied to irq->refcount using
> the static driver name, initialize irq->irq_num before requesting the
> IRQ, unwind the affinity hint and IRQ on init error paths, remove the
> cpuhp instance before clearing the affinity hint and freeing the IRQ on
> teardown, and call synchronize_rcu() after list_del_rcu() when other
> PMUs still hold a reference.
>=20
> Fixes: cf7b61073e45 ("drivers/perf: add DDR Sub-System Driveway PMU drive=
r for Yitian 710 SoC")
> Signed-off-by: Cong Nguyen <congnt264@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227150151.7835=
06-1-congnt264@gmail.com?part=3D1

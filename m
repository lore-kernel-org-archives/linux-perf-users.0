Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213784;
	b=mqVEySzrGC93QAPLSJ8dDj7i63waH1S+298yVIpgb8UjhgemSg6QTWiDTLAKkLpjY50t
	 eU3MDdjqzzkBPRg2LZ4Mpa3MVzLSC/Tm02F6tKN8Op3Kq9MUhCQcx/a8tdXs7FVEogDUH
	 OSQvBFqBuCiY/AuK/e2F75K1a2dNcBX1sxfhbGTsrlm1YOuqzn4EDqOrfj/eArQ+2Xb0U
	 +EIjOwde52ulPvIVSSUxXlqadh8i9YSvc/Jo6WYt193bm5P6VSAbB5pMmuPa3mzSwPsVt
	 TEQesk8kYPa70HztaE+48gY+8LMoR4E4wFyV8IpvA1OSo8NI1WhrkKVhWWOIVYk+zHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213784;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=intNxUL3Gwq2NsX6mqr2pz68oHCVgFNRAg3wQkZz9ig=;
	b=cqTDGiBK0Jx4ITCduSH4yY3P1QEn3QXzP1UbCb53QVHqB+SNQKOzO+vqEsT9sCZ++9tS
	 a7unz4lINdwCr7PJH+S4pf3m+JXyxrzDScB5YC9MoASnvP6nYIIeyuCYjG5bW8f4dF6rn
	 buBe9IR/W4Q7ZpxLDsc+gRaAaOeDtMTvtEu7yRBZyLjSLi8IN58YQPCHXKWAi00R6LYog
	 nPm0pgBEwesqA7f7hZr3L+7g8+cYP3nCyGQGR8IzQ9FqAI3fEttcpx+NEtrb9Wylpltun
	 CXG212hoCXJ5NtZwXgp0xt5pHgsX8SuNqUasN09ogNr9PXoYDrqhx+G4KjXI46h0Ebg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="If3/cbD7";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E396F606A323
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 12:16:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=If3/cbD7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C1001F0089C;
	Wed,  2 Dec 2026 12:16:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796213783;
	bh=intNxUL3Gwq2NsX6mqr2pz68oHCVgFNRAg3wQkZz9ig=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=If3/cbD7yrbwoI9DWYDJRwecyw2wYfntzoJ5EKSA76459/epgTA1JTltjlT3Ychlf
	 mBuEHw5Bs0hmlPpIqVrYQ4FiBBtoiafNrbxwGVOWFXW6A0KrK3E/pPvNuz/2zPxuxI
	 g4xFjmBmyTFWFYO1SZ07WOx9VN4CxdKxwnEmmZaOO7STf1zbVydLOh6Vnf1JUFa7Vx
	 8zgyiMpsep1aBQWcfdZ+/7AqW6nRn1kkZ/88ToJfoICBUisOzj6SMFXPY+ERWRvbVe
	 wfunabTdaPTrngbq7z87iHoIXSnx4Ch/aGcSgdiAV33t+N89Q4u6zUSo8oUAq7wlwU
	 TSWp5PJy70IdA==
Message-ID: <sashiko-outbox-245682@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] perf/core: Don't report a kernel IP for
 exclude_kernel events
Reply-To: sashiko-reviews@lists.linux.dev
To: "JunYoung Lee" <ljyoung04@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261202115902.586760-2-ljyoung04@gmail.com>
References: <20261202115902.586760-1-ljyoung04@gmail.com>
 <20261202115902.586760-2-ljyoung04@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 12:16:22 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf/core: perf_instruction_pointer() leaks kernel page size
  via guest IP
--

commit a820ba38e41084effb8fa61a40e0099cbe14de3a
Author: JunYoung Lee <ljyoung04@gmail.com>

perf/core: Don't report a kernel IP for exclude_kernel events

This commit returns 0 from perf_instruction_pointer() on exclude_kernel
events when the sampled IP is >=3D TASK_SIZE_MAX, preventing a user mode
trap frame with a kernel IP from exposing kernel code page sizes via
PERF_SAMPLE_CODE_PAGE_SIZE.

> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index 4ab3919ac78e9..4c7f173d716a3 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -7858,6 +7858,8 @@ unsigned long perf_misc_flags(struct perf_event *ev=
ent,
>  unsigned long perf_instruction_pointer(struct perf_event *event,
>  				       struct pt_regs *regs)
>  {
> +	unsigned long ip;
> +
>  	/*
>  	 * Hardware skid can lead to a scenario where a PMI is
>  	 * delivered after the CPU has already entered kernel mode.
> @@ -7870,8 +7872,18 @@ unsigned long perf_instruction_pointer(struct perf=
_event *event,
>  			0 : perf_guest_get_ip();
>  	}
> =20
> -	return event->attr.exclude_kernel && !user_mode(regs) ?
> -		0 : perf_arch_instruction_pointer(regs);
> +	ip =3D perf_arch_instruction_pointer(regs);
> +
> +	/*
> +	 * A user mode frame can still carry a kernel IP, for example when a
> +	 * debug trap is taken right after a jump to a kernel address, before
> +	 * the instruction fetch faults.
> +	 */
> +	if (event->attr.exclude_kernel &&
> +	    (!user_mode(regs) || ip >=3D TASK_SIZE_MAX))
> +		return 0;
> +
> +	return ip;
>  }

[Severity: Medium]
Can the should_sample_guest() branch still return a kernel address >=3D
TASK_SIZE_MAX on an exclude_kernel event?

An unprivileged user can open a PERF_SAMPLE_CODE_PAGE_SIZE event with
exclude_kernel=3D1 and exclude_guest=3D0, and run a KVM vCPU in guest user
mode (PERF_GUEST_USER) with a guest IP >=3D TASK_SIZE_MAX.
perf_instruction_pointer() then returns perf_guest_get_ip() without the
ip >=3D TASK_SIZE_MAX check, and perf_prepare_sample() passes data->ip to
perf_get_page_size(), which walks current->mm on the host and reports the
host kernel mapping's page size.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202115902.5867=
60-1-ljyoung04@gmail.com?part=3D1

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443963;
	b=hWvUni20almblAyWdBfsGJNQR84tFkPP2bWrC8qkXcpCjI6ADx952523HYSb+QEceS5V
	 Ll11GDyAIxDfn3qkOvZI6K9jYY8PBu8JUaZF0G9oUtm/OkXL/v7EhKfYmaLSZyygQbjjW
	 RDQZRUd1zWisdPZ+cLkge6DLoABbDhJVW1pCT39dKfHHlDztxX/k+6LWT60eklFaVjMuI
	 WTSZHzQ0gWTaJl89YMKScEr30JuV1+SUWePcj0Cvg+PfRDqPgYa4Ku+oenubSIeXaZOAK
	 TnS5C5VRELx3OQdmLM3S38SQ/28RMQNzDjMAOdCxkekjkLdbWB9oB2Xv8fysl4XbEvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443963;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EQSSKt9SqtE/cgnA08MFcLlbsDB9eIWVlnr+/tvvRZM=;
	b=gU3nhKRO68BWvEL6huIGMlkD+4D0qQvdK37kEbE6Lj71H46haNMSr+Idl6GV5M8uhIHf
	 p72OxLElLfBvLZuEnksEgr6ecrfPoNKHQ6ewBLZhuskR020BFhBvMPFyi+oGry3ddR8ki
	 /tulvEL4b70CltL3xWOh/Wbl0zbxQqRdg1Ze4IllTQlGA9FNvMsTZa89RiaILGg0crLYb
	 LrS+e80PQ0+tkCaCdC+fBt63Euf3hufpT04asE/mlciUuu3pYd6H4IytFwwouw/7CR0KW
	 Quuzv+uBfmgGhAejD5peXNnjzMxipkm8rLLqRXBGX7Sch6pNlS4r5YuplPBCacveyBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mm6TsLoQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39D51606A326
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 17:59:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mm6TsLoQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDEF11F00936;
	Wed, 16 Dec 2026 17:59:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797443963;
	bh=EQSSKt9SqtE/cgnA08MFcLlbsDB9eIWVlnr+/tvvRZM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Mm6TsLoQFPma4tiAcCm+NW0ID2Q3R64BLQKWFR0JAgofZsrswWu2vuY/3nA7+k5cX
	 sUZdAS/f8+Arh278PHOv3yOWj9ifz36W+ZqWwvFbjFP7iEU4OX1Un9lJq9XBrqpQ7M
	 Hca2+rnVWZY0VbS4R6TF5g2QxfRbDsjg7kUeqGqXbXEa9jW7OHLhePQ2onxUwOynTB
	 2gA9gUrJXJ5MVkhC1JmcvRPnLfokB45Fw9foM636dMySgzHNfKWGj7K1i3g9LrtWmT
	 Sm+bFin3PytLIdnXRVurzMgRiXnszLY/Ch7iCIvBdZdYOn47rxIUEKq0ndURWwi2Ml
	 Xbk666/F8AXjg==
Message-ID: <sashiko-outbox-273625@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH V2 09/14] perf/x86/intel/pt: Fix AUX sample NMI racing
 with event start and stop
Reply-To: sashiko-reviews@lists.linux.dev
To: "Adrian Hunter" <adrian.hunter@intel.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261216173958.102826-10-adrian.hunter@intel.com>
References: <20261216173958.102826-1-adrian.hunter@intel.com>
 <20261216173958.102826-10-adrian.hunter@intel.com>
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
Date: Wed, 16 Dec 2026 17:59:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf/x86/intel/pt: snapshot_allowed window in
  pt_event_start() races with NMI
--

commit 32175cabc370a15c46ef3c23ba8e391fb7287ff6
Author: Adrian Hunter <adrian.hunter@intel.com>

perf/x86/intel/pt: Fix AUX sample NMI racing with event start and stop

This commit adds a per-CPU snapshot_allowed flag to prevent
pt_event_snapshot_aux() from reading output MSRs or updating data_size
while pt_event_start() or pt_event_stop() is modifying the same state.

> diff --git a/arch/x86/events/intel/pt.c b/arch/x86/events/intel/pt.c
> index ca7d88308dd75..6db104fdd8888 100644
> --- a/arch/x86/events/intel/pt.c
> +++ b/arch/x86/events/intel/pt.c
> @@ -1685,6 +1685,14 @@ static void pt_event_start(struct perf_event *even=
t, int mode)
>  		return;
>  	}
> =20
> +	/*
> +	 * Until pt_config_buffer(), the output MSRs may still point to a
> +	 * previous, possibly freed, buffer, so pt_event_snapshot_aux() must not
> +	 * read them.
> +	 */
> +	WRITE_ONCE(pt->snapshot_allowed, 0);
> +	barrier();
> +
>  	buf =3D perf_aux_output_begin(&pt->handle, event);
>  	if (!buf)
>  		goto fail_stop;
> @@ -1698,6 +1706,9 @@ static void pt_event_start(struct perf_event *event=
, int mode)
>  	hwc->state &=3D ~(PERF_HES_STOPPED | PERF_HES_UPTODATE);
> =20
>  	pt_config_buffer(buf);
> +	/* The output MSRs now point to this buffer */
> +	barrier();
> +	WRITE_ONCE(pt->snapshot_allowed, 1);
>  	pt_config(event);
> =20
>  	return;

[Severity: Medium]
Can an AUX-sampling NMI still corrupt pt->resume_allowed and
pt->pause_allowed inside pt_config_enable()?

pt_event_start() clears pt->snapshot_allowed only after the
!(hwc->state & PERF_HES_UPTODATE) early return, and sets it back to 1
before calling pt_config().  On both paths, pt_config_enable() runs with
pt->snapshot_allowed set:

pt_event_start()
  ...
  pt_config_enable()
    WRITE_ONCE(pt->resume_allowed, 1)
    <NMI>
      pt_event_snapshot_aux()
        READ_ONCE(pt->snapshot_allowed)      /* 1 */
        WRITE_ONCE(pt->resume_allowed, 0)
        if (READ_ONCE(pt->handle_nmi)) ...   /* 0, skipped */
    </NMI>
    WRITE_ONCE(pt->handle_nmi, 1)
    pt_config_start()
    WRITE_ONCE(pt->pause_allowed, 1)         <-- resume_allowed stays 0

Tracing is then active with pt->pause_allowed =3D=3D 1 and
pt->resume_allowed =3D=3D 0, so after a PERF_EF_PAUSE, PERF_EF_RESUME
silently fails to restart tracing.

If the NMI instead lands between setting pt->handle_nmi and setting
pt->pause_allowed, pt_event_snapshot_aux() sets pt->pause_allowed to 1
before pt_config_start() finishes.  A PERF_EF_PAUSE NMI can then race
with pt_config_start(), which only re-checks PERF_HES_STOPPED and not
event->hw.aux_paused after writing MSR_IA32_RTIT_CTL, leaving tracing
enabled while paused.

Clearing pt->snapshot_allowed alongside pt->handle_nmi before the
PERF_HES_UPTODATE check and setting it after
WRITE_ONCE(pt->pause_allowed, 1) at the end of pt_config_enable() would
close both windows.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216173958.1028=
26-1-adrian.hunter@intel.com?part=3D9

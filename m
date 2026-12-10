Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920909;
	b=jc7FLQJh35VMyHfDtGfbp0xSGnC4/rk56Rc7D9G4A4+e9oeN3DooSPJWo85eV+H1yPBi
	 g/Vl2nlRBbe9dVNherCuI975zJexRszStAu0KQMaHBaRS+R5r/Rj/Y0MyBYV7iurV9Dye
	 sYTlDHViPdGfJKCmy3WLT8NhSwnTCbw0Vknt8QmqRuHFhKoIYeF/gjUcuBsWIzSIH6gSl
	 g8p6l7kRCEkEQSpANI8YFcA70lZ48QSq8fvd4iFwI5QYrnt6L18dQMh29q1ozJImlp3IK
	 avSGcwP7a11+IYWAJ+vTZVyNaUD2gA+EtNukQRkBrMjgK7ezFK4o8con1KS5DZ4TwUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920909;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NWbPZnFDC15uTw1brSPnYAbqZPV9BlxPRoi9xKL53so=;
	b=D4UG0JE52MFqaUMK7ctwWCla+2vTaDIiE5CS+bv6YD7d4GNhjkRgcXhfgiuLfCS9MQZm
	 JJd6ZAp2wt/+jppnx9Bndn83JB31zFSeEpQNyjeUJ8IYaMDUdQWRISN0w/t+x/U0yuF7p
	 8AUWJUEF2P+eFzASOG0YG7Vo3OpqOHBJvkXjcz/nupuH8LWCXULSbNpsnXMTkqBt28Mez
	 EDaOOHrYmj8nnT412LsO/1CdMPn7PNVnLhN6ujwQr3+V2LxG0ieW+uzcKTFMCoxks8uTV
	 aW/QrQnnIYOFjCOncIsd79XUI39gzfd20iKZ6zWW4S/uAdpB5y8LAsncU3HZRMujy9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RifkPbIQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8324606A6A2
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 16:41:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RifkPbIQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B6E91F0092B;
	Thu, 10 Dec 2026 16:41:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920909;
	bh=NWbPZnFDC15uTw1brSPnYAbqZPV9BlxPRoi9xKL53so=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RifkPbIQCWsDlHk3ecdE90Xu2uKMgNlUUvqaUDpgoFyNKGd80sfONqYVa2vpDxw0K
	 DU1V5IjWnOBQyWNSOEG7uNPgdGzfjAQDYFBJ0Lj5XgID25DaqCBa+vi1VllfuPCppy
	 /LXcFEzzNkfciZveS58e43qkEg1ZabDjcNFLKRyH6/o994dFo9DsW7xmrj5rFcX1+E
	 hCGiL0PKLi5vM3VIZgmcjVRF87/9zR/KvIRiFoBhysoI/CEhLQHiB4PbgY2m8Wg96k
	 iAJh/7LEYrHxxdIAuaoLw0U56SCGKdvdTDO18mS0bMUnivYkYz6UcNgu36l2qh7NNL
	 phqLG5Sv8sLpw==
Message-ID: <sashiko-outbox-261637@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 13/35] perf cs-etm: Track sched out events
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261210-james-coresight-jit-v2-13-981dc795deb0@linaro.org>
References: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
 <20261210-james-coresight-jit-v2-13-981dc795deb0@linaro.org>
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
Date: Thu, 10 Dec 2026 16:41:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf cs-etm: cs_etm__process_switch_cpu_wide() accepts tid -1
  on SWITCH_IN
--

commit ca6e9a73e53828ee0cab9a250e35a321f1ecb674
Author: James Clark <james.clark@linaro.org>

perf cs-etm: Track sched out events

This commit removes the PERF_RECORD_MISC_SWITCH_OUT filter in
cs_etm__process_switch_cpu_wide() so that switch-in records are also passed
to cs_etm__associate_tid().

> diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
> index 016629325b3f1..ff6239949066f 100644
> --- a/tools/perf/util/cs-etm.c
> +++ b/tools/perf/util/cs-etm.c
> @@ -3037,16 +3037,6 @@ static int cs_etm__process_itrace_start(struct cs_=
etm_auxtrace *etm,
>  static int cs_etm__process_switch_cpu_wide(struct cs_etm_auxtrace *etm,
>  					   union perf_event *event)
>  {
> -	bool out =3D event->header.misc & PERF_RECORD_MISC_SWITCH_OUT;
> -
> -	/*
> -	 * SWITCH_IN events carry the next process to be switched out while
> -	 * SWITCH_OUT events carry the process to be switched in.  As such
> -	 * we don't care about IN events.
> -	 */
> -	if (!out)
> -		return 0;
> -
>  	return cs_etm__associate_tid(etm, event->context_switch.next_prev_pid,
>  				     event->context_switch.next_prev_tid);
>  }

[Severity: Medium]
Can this corrupt the global tid -1 thread entry in session->machines.host?

When an untraced non-leader thread exits, exit_notify() -> release_task() ->
__unhash_process() detaches its thread_pid while its thread group stays liv=
e.
When do_task_dead() schedules it off, the switch-in record carries the live
tgid in next_prev_pid and -1 in next_prev_tid from perf_event_pid_type().

Without the PERF_RECORD_MISC_SWITCH_OUT filter, cs_etm__associate_tid()
passes (pid, -1) to machine__findnew_thread().  Neither thread__init_maps()
nor machine__update_thread_pid() rejects tid =3D=3D -1, so the tid -1 threa=
d is
bound to that pid and given that process's memory maps.

In per-CPU mode, cs_etm__init_traceid_queue() uses the tid -1 thread when no
valid context ID has been seen.  Corrupting it causes decoding to read
userspace instructions from an unrelated process's maps and attributes
unknown-thread samples to that pid.

Ignoring records with tid =3D=3D -1 or pid =3D=3D -1 in cs_etm__associate_t=
id()
would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-james-core=
sight-jit-v2-0-981dc795deb0@linaro.org?part=3D13

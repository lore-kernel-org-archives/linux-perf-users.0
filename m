Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261678;
	b=Ci505RYnlnITmfj0HcHjG53k3NEOJ+JiP6OXe3tdTcNSxVJScHmFwHRIGGusDmXfMLKE
	 gswAV4j8rQcDDUjHwOJ6jOOf81gt6zwVlp+4jcLmK+nuFRAZy33DvnC9wwGOhj9tIMLQ1
	 0giGAXFYecgQBkaUGdepqYggG6lOkTzEIZUdHZ4/Kv3MSZ/zW1jHqtW9G766uCQOYq2Bh
	 OjLgEL5zSGbF9mEtwOEP0v2VP8F/SOC4DeJK3IFowmun7TyT8HBFAl34YwqZa7fD3iCH7
	 IU3eQ9i00/zKDBqbaOsex4Xzkc/aMSKAOoj6Xsf806y90kcTj5r9G5iHWrLX1Z5X7og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261678;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=D9INJfl24T0lFulcYsiGSYGMSwmqPzYV7Dl0yClM0jE=;
	b=ZJOxtjWUxONWtJGGbzDiBIdsRhrDG8xamvzRjvnY89XSinLw7YPrLt28WRf4pEp5N1sd
	 ElE6s59pcDMv3m60nT3CehTMkOlAWNdvBAkmKlKPGtCYB1ScAQY7HXYh2Sl8aUBWjnP62
	 m4h6OMrK1gl0LnU7yGhPmnzMCFyTYfIRmaafHgU8XJBeYeUBvTrYQgW09c2cJGMoHrMO+
	 xAWvxgN3XEmVGpSsosokPLGI5T4dGDs9RWdc0fNdcwR6W3Bm+dTaIbGm84wsOtvEIsCAn
	 v0uesTphuFkOQx+08Yq7h8dcbXCQN44ALvNUb4sxPiXp5C1futDugHGj1+N+jCT2JYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N39BZila;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AA0F606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:21:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N39BZila
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACD361F01566;
	Mon, 14 Dec 2026 15:21:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261677;
	bh=D9INJfl24T0lFulcYsiGSYGMSwmqPzYV7Dl0yClM0jE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N39BZilaJvwZV0QgrgoYR8fHkysfZnIXpivoPEbiR/u/uBk3mLbLIeYevq8gg2/AS
	 +pe/CxbSfoNbV2WPDepzbIWqJbHj2Yop91Kamrh5J9oDe0IGvhpiznzvMcoWmGKx64
	 KsFDiQOfHALH3lHxGV3np23pqk7ObNxFZHUOyU3RvaFUArt0sQHK9I4Nvnr8r3+ohL
	 1BTen+EX0OlJzy2QP2l/M+kqzZncJ26Ff3mWdvFXwZaCsCW9anqKUJotz2gB1X6URg
	 OCrw1MDGjZT47IGHqk98m2BROTDT/3fNoz+7odrE8OP4fV0c+Oe0lBbqxYg3BvL4Ib
	 x4lEotTf7pIYg==
Message-ID: <sashiko-outbox-268846@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 14/36] perf cs-etm: Handle PERF_RECORD_SWITCH events
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214-james-coresight-jit-v3-14-ded477841da5@linaro.org>
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-14-ded477841da5@linaro.org>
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
Date: Mon, 14 Dec 2026 15:21:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf cs-etm: guest switch events pollute machines.host thread
  table
--

commit 2dcb87a803d25f82908e457233c512122a128689
Author: James Clark <james.clark@linaro.org>

perf cs-etm: Handle PERF_RECORD_SWITCH events

This commit adds handling for PERF_RECORD_SWITCH events in CoreSight ETM
decoding and also associates sample->pid and sample->tid on
PERF_RECORD_SWITCH_CPU_WIDE events.

> diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
> index a604b1a5d3ab0..32a2f4a32e85e 100644
> --- a/tools/perf/util/cs-etm.c
> +++ b/tools/perf/util/cs-etm.c
> @@ -3038,12 +3038,25 @@ static int cs_etm__process_itrace_start(struct cs=
_etm_auxtrace *etm,
>  }
> =20
>  static int cs_etm__process_switch_cpu_wide(struct cs_etm_auxtrace *etm,
> -					   union perf_event *event)
> +					   union perf_event *event,
> +					   struct perf_sample *sample)
>  {
> +	int ret;
> +
> +	ret =3D cs_etm__associate_tid(etm, sample->pid, sample->tid);
> +	if (ret)
> +		return ret;
> +
>  	return cs_etm__associate_tid(etm, event->context_switch.next_prev_pid,
>  				     event->context_switch.next_prev_tid);
>  }
> =20
> +static int cs_etm__process_switch(struct cs_etm_auxtrace *etm,
> +				  struct perf_sample *sample)
> +{
> +	return cs_etm__associate_tid(etm, sample->pid, sample->tid);
> +}

[Severity: Low]
Should cs_etm__process_switch() and cs_etm__process_switch_cpu_wide() skip
guest events with perf_event__is_guest(event) before calling
cs_etm__associate_tid()?

perf_session__deliver_event() calls auxtrace__process_event() before host
and guest machine selection, so guest switch records (such as those
injected by perf inject --guest-data) reach these handlers and get
inserted into machines.host.

If a guest TID collides with a host TID whose PID has not been recorded
yet, machine__update_thread_pid() refuses to overwrite the non-negative
PID later, leaving that host thread with the wrong PID and maps during
CoreSight ETM decoding.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-james-core=
sight-jit-v3-0-ded477841da5@linaro.org?part=3D14

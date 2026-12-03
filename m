Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796296798;
	b=XEipFpdpBoU/qJWFU8nItDGiiz/6Viikz+wy7PdaJmngLtnwmY9u1yI7Ah562s9t19Oi
	 /5SxTTUMDHmdWwxKpZ/8i7Og/WREcrx9N+TEBa5JPA7MYfx0MM+cQ48XH0NACpZw+CsBk
	 Er6si1hAE0msqwujgZAoAdzxSCLkey8mh6vSH4ty9QE02BeGL3NTvTHYst9n53LAxhT38
	 iJ2xOnVmQ5BB6Y+RJuIHzX5DZNFd+4TEiw2TgcX/sjATRC7cwzz7qOS4UVr/Eu19OkVi2
	 yL2Erj09YafVrUrIx3d6qHD3MoGLCkBSCQgYdEnHQbGq0pvor7HQHSm2rskSmsS9Vhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296798;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Scanned-By;
	bh=nCq6HCEaOmwacUpKQzAVNmGJH/V0oTLZXvt0XRNIfqU=;
	b=1euoY7C4MmpUaaGwdl9AodXo47aLkEuEAnXYvd3eJ+wacRHIScoN326znD/OIpF7ylHS
	 zq/zjZDFhmCwJiJ8eT8rcdnNH5EeltjiA7IS1Q1lPkr5DArsGjqxh8wRhuDYXvQcEDhKU
	 mCGwQKiwCdgF6fAXfb3E8D34csTideNOEgnBw4XaDwcPxUWzgo40UAjrb3Zm99EdFFcaj
	 0OaJ4MIG5cvHS5emal0NKyX6op1Hh2FkqouQtWBbfOdu2x853hHoC6uWAWeOnMzcOaixY
	 DZvNL8lsIS3Y1snypUXO3r1SDloXLbf1Y3a0Lpbn00Z853x7wXGmUCyXg41kZoMsiFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="g0Ok9lY/";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCD13606A32F
	for <linux-perf-users@vger.kernel.org>; Thu,  3 Dec 2026 11:19:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCD13606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=g0Ok9lY/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796296796;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=nCq6HCEaOmwacUpKQzAVNmGJH/V0oTLZXvt0XRNIfqU=;
	b=g0Ok9lY/dH/bO6jwSvKGJi+/zQazGUQcWIFhFuWx6PY81nxHFrPjme1ubiKOSkKoepwHCX
	Qw6hZ0F7WpyzwO6nTMxjGRfW5xJPV1AFx2rZ0PgnHM5sGPARkQMx2baOVsQmvzrkzLdwA5
	0EmQ5KKtXDMH4+hT4t9OHHab9I3TbSc=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-668-oLg0G41xOYOx45l4NBed3w-1; Thu,
 3 Dec 2026 11:19:53 +0000
X-MC-Unique: oLg0G41xOYOx45l4NBed3w-1
X-Mimecast-MFC-AGG-ID: oLg0G41xOYOx45l4NBed3w_1796296791
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id DF7AF19055CB;
	Thu,  3 Dec 2026 11:19:50 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 06BEC1809B45;
	Thu,  3 Dec 2026 11:19:46 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Thu,  3 Dec 2026 12:19:50 +0100 (CET)
Date: Thu, 3 Dec 2026 12:19:45 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>, linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org
Subject: Re: [PATCH 1/2] uprobes: Add missing read memory barrier in
 prepare_uprobe()
Message-ID: <axFQUZnsv6VDEjBJ@redhat.com>
References: <179629192497.2709886.2379669650835098449.stgit@mhiramat.c.googlers.com>
 <179629193610.2709886.11297976479121076597.stgit@mhiramat.c.googlers.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179629193610.2709886.11297976479121076597.stgit@mhiramat.c.googlers.com>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

On 12/03, Masami Hiramatsu (Google) wrote:
>
> --- a/kernel/events/uprobes.c
> +++ b/kernel/events/uprobes.c
> @@ -1101,8 +1101,17 @@ static int prepare_uprobe(struct uprobe *uprobe, struct file *file,
>  {
>  	int ret = 0;
>  
> -	if (test_bit(UPROBE_COPY_INSN, &uprobe->flags))
> +	if (test_bit(UPROBE_COPY_INSN, &uprobe->flags)) {
> +		/*
> +		 * Pairs with the smp_wmb() below.
> +		 *
> +		 * Guarantees that if we see the UPROBE_COPY_INSN bit set, then
> +		 * we must also see the stores to &uprobe->arch performed by
> +		 * prepare_uprobe().
> +		 */
> +		smp_rmb();
>  		return ret;
> +	}
>  
>  	/* TODO: move this into _register, until then we abuse this sem. */
>  	down_write(&uprobe->consumer_rwsem);
> @@ -1121,7 +1130,8 @@ static int prepare_uprobe(struct uprobe *uprobe, struct file *file,
>  	if (ret)
>  		goto out;
>  
> -	smp_wmb(); /* pairs with the smp_rmb() in handle_swbp() */
> +	/* Pairs with the smp_rmb() in prepare_uprobe() and handle_swbp() */
> +	smp_wmb();
>  	set_bit(UPROBE_COPY_INSN, &uprobe->flags);

Acked-by: Oleg Nesterov <oleg@redhat.com>

But I guess we could use test_bit_acquire(UPROBE_COPY_INSN) and
smp_mb__before_atomic() before set_bit(UPROBE_COPY_INSN) ?

Oleg.


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797367823;
	b=gJAiwhr5vtXrvr9xfp7rHlrwcOxqF88myWa4pEe5VzSRSzPQR8aAoWWKhEQQpcAbSGOb
	 wOLfbJ2MUecbUwVXAOseS0mCsRkIBU5elZh/p7lNg5oBl7lr/GikKSchrewLpgJziM7aX
	 lM7KRrPFAOkk3s1EU73JV+wwt3i9GXYwBJDld23QbI+eOYDZGpVh+iuzPzuqjZREhv5eU
	 V5CkvX8wJ24WpTVO64Nbek/KTs8wCvM96mkbx7BczrmTPGNNEtYhYAcGEmCPgGODGNwLC
	 OQsnRqqh5jGRicfg5fVSDidouYNIxxic0b0LbDojT7hMocUa7s15Ghc8jAvQ3Ct+sCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367823;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META;
	bh=cIYKm2mFOhv5ZVQ6P6BHxBbNwUBm46cGPUMnDM+u7O0=;
	b=trMXnXd3Bj8ywtpDx64Sftlta/JofzlEBPuGWzx3m0nMT7viObBY/e8nbRcGNeFSj3G0
	 nI1zenpw26zK1TF8rCjzLqdTP6QOv9P3LnPEXntU43ULMyWbfRELPLCwpu0BZKUg1a+Zr
	 2StLw3U/TamW8WwOwsQ/I4DkTnus6Vk4BVjddHBSHhOBF+9M2ysdE7RkFEPO2p4aURxY5
	 AIRmbzZw7xrfem9mJhr0GXEUekXR03trECdww61bFOAGXLdkM+/KY9KzavjYsxBG2tVZx
	 FtsSEE9i/zU+/jlKG+7Fv8Hd6/ISZUrws6eqlRP8f2yXJm4EzprUEIhDFMWW2W2oZdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=x3R29KLv;
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 162C3606A31F;
	Tue, 15 Dec 2026 20:50:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 162C3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=x3R29KLv
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jpq1c4WnCz8vpW;
	Tue, 15 Dec 2026 21:50:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797367812;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cIYKm2mFOhv5ZVQ6P6BHxBbNwUBm46cGPUMnDM+u7O0=;
	b=x3R29KLv1WMB/Hy3r2UeBV86OIuabGIOfu1BfAUisvZ8EUYxFEuI6F0+0R5qrq9fhBO2/x
	9Gig0vnILWTuPMCLZ+dYOlG3qP/w1pJsyLJFeH+h/N4oNwoK86lgGKBuPC3m2mfOgyfa7S
	TgPe6JJW+Oaq+C8MPOicPKWzjHMBVBmQT6jRoi295U8vWHW6242NJhEIdnBFsmv3q2QQ9O
	s4DTLboUQ2wnL/hc9psgC6T9asqN9fbLqugXhBEqf34pk83q35ynAWzcLpHqXgEeOBJZf9
	tsm6dMqe+d4C46NJA0BVorWTOQKyXbM42Ri85fJ42DHqiYm04oBLioBeneO1fA==
From: Oancea Catalin <john3@mailbox.org>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Kan Liang <kan.liang@linux.intel.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ravi Bangoria <ravi.bangoria@amd.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>
Subject: Re: [PATCH v7 2/4] perf/core: Throttle a group from an irq_work
Date: Tue, 15 Dec 2026 22:50:09 +0200
Message-ID: <20261215205009.53978-1-john3@mailbox.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215090629.GW2668804@noisy.programming.kicks-ass.net>
References: <20261215064712.2176-1-john3@mailbox.org> <20261215064712.2176-3-john3@mailbox.org> <20261215090629.GW2668804@noisy.programming.kicks-ass.net>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-MBO-RS-ID: 69a14e35793733a363b
X-MBO-RS-META: 8768bqn4ksy58k393nc8kmm4qxum3opu

On Tue, Dec 15, 2026 at 10:06:29AM +0100, Peter Zijlstra wrote:
> I do not understand. perf_install_in_context() must use IPI if the
> context is active. If the context is not active __perf_pending_disable()
> will see cpu<0 and not do anything, since event_switch_out() has done.

It does for an enabled event. But an event that is opened disabled takes
the shortcut from db0503e4f675 and never gets that far:

	if (__perf_effective_state(event) == PERF_EVENT_STATE_OFF &&
	    ctx->nr_events && !is_cgroup_event(event)) {
		raw_spin_lock_irq(&ctx->lock);
		...
		add_event_to_ctx(event, ctx);

Nothing there looks at ctx->is_active, so the new sibling is linked into
a group which is active on another CPU, under ctx->lock and without an
IPI.

I didn't want to trust my reading of it, so I counted with kprobes on
09a36f3815fa (7.4-rc6+) in a KVM guest with two vCPUs. One task spins on
CPU 0 with a group of two cycles events, and a thread on CPU 1 keeps
opening a disabled sibling in that group and closing it again. After 20
seconds:

  perf_group_attach() on CPU 1               477124
    with ctx->is_active set                  474648
  __perf_install_in_context()                     1
  __perf_remove_from_context() on CPU 0      474670

The one __perf_install_in_context() is the first event of the context.
So the close comes over by IPI and the open doesn't.

That's all the lock in the irq_work is there for. I should say that I
have no test which makes the walk go wrong without it, and the group
walks we already do from NMI are no better off today. If you'd rather
not have the lock there, I'll take it out again.

> This feels like superfluous state. There are a ton of bits available in
> the new throttled word, and it is trivial to set bits on the leader if
> that is so required.

Yes, that's nicer. I'll make it a bit in the leader's hw.throttled for
v8 and the field goes away.

Thanks for looking at this,
Catalin

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054659;
	b=RkcNWrKAqhmpNzfEBxz2avI4ahQqF3xZ2R2+TqDxQdSALol0nhy+K3pexphAYy4D1yxO
	 vKEpGr1oVX++SUxcDfuJCHQtqr67XnFsC8px+I4gunmsND8hQ18VXIqhQMjx5Ru/Oxrql
	 H11WEIGQHkIIH8JrRqFvsdXRJcDLNHbzitwmTJ2b0muNpO5e1wPdTQVsUtiKnn4MaTLHw
	 SohvyXlO86ux3plO73f1A5syhR3EZzdP9oCBD262H50FhrtAx9NUJ/Bn4rfBrm1tgn2Qe
	 KUpCE18lwcfVdvJQFev2PmQVdIfhYAvq9zUKDJlKYsM9XsfG8o3Da/GTVXfsZs79BfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=MXWf7aMXyy9B1X69laqGtWIT82j0a5HmGdgHUi43Eco=;
	b=qF8qEeY/MW0N4LANdIQ6H9YwVeHhjdVAFuzQu8fMeANk8EmQRgBePRVGlc3fdgZoIFpT
	 uR4v+fLN11sROlBEEyPGUmSkW8GeOzNqNFksXrQbTdDw/HEURCK/RMLPxBE6lE5P0eB5f
	 5e7dtYOCzdEKSJxyQdhiXsONqsMi05E4TywaKKSDe3yaHg+rkWSDitqEKGHhKfPMYszrh
	 NiSRiZjUMHJIu0+GLsjkdy9WqXIiq0/o0VLehBSowZZQCKKp+iVx4f8t98ZW4/JprtmTf
	 kzNXHtHLdy23oW3Dfq8oBFj9XdNT9jC/NFYH1xwj0WywCvzYORtCy/xGb/DB8v2JteA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmnk.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="PV+Fuly/";
	arc=none smtp.remote-ip=209.85.128.72
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com [209.85.128.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36E65606A32C
	for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 16:04:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36E65606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmnk.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PV+Fuly/
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4a1f03f2e8aso93825805e9.1
        for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 08:04:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796054657; x=1796659457; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MXWf7aMXyy9B1X69laqGtWIT82j0a5HmGdgHUi43Eco=;
        b=PV+Fuly/4f9TqDZU5n+z8z5vawOunvz6ds/iS2ccEVW1u80NAAJecvauVlUN19gJUG
         MUeEewZFfdTR+weHnXWoNb8j1Q4MbtCEylmF4a/VOHpuNR/Q4L1M5+l0pNR9tMWVQuBV
         uI7OevoS/hMYYxv+pVs23QJNvFBbP41JZIie9Tvt5W4kTdVSuZdc1A/IH3joTF9wAKOa
         oixXJVIUeJpe1aIV9WtG3e0j0Wh2pMMfAlZF8pDlg/hy8sFET51a+/Vi7nkHvBwvpyEb
         1mgFyzFklQht4NHdOdxAqhGQ+CrMAczt250QUwnLqSnUeo4K5BH2N9qCmeHWlqKnRtzD
         9mXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054657; x=1796659457;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MXWf7aMXyy9B1X69laqGtWIT82j0a5HmGdgHUi43Eco=;
        b=VhE7yL5i86gmlhDnpsOBNRf1dF9oxSlLXOy5QWSg5sBVbeG5ns71u6B4ghqhpFw40K
         tb3d6kiIKyH5mfCPmBuqs3cW7Bz/g57gY83CjLrZkryraRBRxyPNZmSGpz+AL8rm8wr6
         BP3WGwiWPuKAgaFlXJfPX1aRn7VyKI0Bhtl6da/Lsx0CuCENM2W9dfz+yPGotpTuFwap
         WZOue11vMm4RLm6BItaoJpdR/m2mIG+RGQE+VvS6VDMJQe2SsBfXw8WPH+PduM5CkEqg
         s7BH9aiv37YtrauGUVodpzd5Po11xzHUP9tk6m3wk2lu85gu1EN/yDzsP/vUJ0f5tw1B
         k+8A==
X-Forwarded-Encrypted: i=1; AL+hErG6bKkGfWR6+fBdnBf35yDkIDfu0OSwhKAwEdEFWjU2G1dbJqsDJVQfRz2Md5B9fLQbzNfFyg1KwKay0kqhLSRF@vger.kernel.org
X-Gm-Message-State: APuU4Z/L14BPrHW/61h/AgL8dkamE3rA2Bssajwz9pxLGJVE4YSk4SoH
	P1+vZsMynThajf4rxD+olfpVyDCcv0z/Q3I4cpDVsSC/ej2671zewsKsnehp490e+j2NKWTqKw=
	=
X-Received: from wmg12.prod.google.com ([2002:a05:600c:22cc:b0:4a1:8e4a:36d3])
 (user=dmnk job=prod-delivery.src-stubby-dispatcher) by 2002:a05:600c:34c9:b0:4a3:5d64:df91
 with SMTP id 5b1f17b1804b1-4bb88810d28mr750706215e9.18.1796054657328; Mon, 30
 Nov 2026 08:04:17 -0800 (PST)
Date: Mon, 30 Nov 2026 17:04:16 +0100
In-Reply-To: <20261126154041.GJ49833@noisy.programming.kicks-ass.net>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261124180611.75836-1-dmnk@google.com> <20261126154041.GJ49833@noisy.programming.kicks-ass.net>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261130160416.2641921-1-dmnk@google.com>
Subject: Re: [PATCH v2] perf/core: check perf_allow_kernel() in PERF_EVENT_IOC_SET_FILTER
From: Dominik Maier <dmnk@google.com>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Dominik Maier <dmnk@google.com>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, linux-perf-users@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, dmnk+artist@google.com
Content-Type: text/plain; charset="UTF-8"

On Thu, Nov 26, 2026 at 04:40:41PM +0100, Peter Zijlstra wrote:
> Does this want a Fixes tag? Or should I stick this in perf/core for the
> next cycle?

Putting it in perf/core for the next cycle sounds right to me. Counting
tracepoints intentionally skip perf_allow_tracepoint() when
PERF_SAMPLE_RAW is unset, so tightening PERF_EVENT_IOC_SET_FILTER under
perf_event_paranoid >= 2 changes long-standing behavior enough that
soaking it in -next rather than backporting via Fixes seems safer.

Best
Dominik

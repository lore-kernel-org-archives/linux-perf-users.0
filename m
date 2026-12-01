Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796169004;
	b=paNxDRJGueXfgM3W7uiFlWtXPZ3d+TSm6I8WHfHDGq64yD08pQeaENuINCh5wjGjVKeW
	 Xju1FrcDKnmOAfo0yhYA83R0GiQ43e/vwW5Wni2ZY2QjCZLEXWsd7EYUo5z9sa+4AKqGI
	 LRpFxlSQJnuolJfrf8ntp0i0hBkJpJuoSXCPUKp6pqozRcAsb3CflKD2MCBMEcOzQSl0p
	 yMgFTJdpS0LQx/G4YckFQxszXOiQZSGDUv6si3LZOjTVmql0w0ihN+DGEqNOFgmaD5PN7
	 BONrzq6omGFAbcKXVZ9+wxItRJhbyQX3rs0noGg7hMfjAdXs0KKzWUZyrHAzhVKUR8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796169004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=KbKWVhOCYdQVFGilIVUoJSbC0eQxgpcCLy3NFmjCWWo=;
	b=qKeFLgNM+vLuULXRMc3xbKtfNuhBkHe5XD4OCZlzxUhZyaRdA7ibBZyCoDMlP1pcY43b
	 Sd4O++FSBLtnruHcipWtr/kvVkpsO1Wg4LIIttnTQRJO48Y+rTA9fyjCrkQESenT+N96n
	 9x5fdM0oyb8vBa/nDiju7MRO5FgbHVlB3BaMrbSerGo37/ftmRlnZiSmu9sreO/BVH2Hj
	 fV4H6QI6UHWnjxLQ1kBf/VtPvi7DjoRzCZXtPVmO4seOk+300P78kPogVsSkHGSp1yyAu
	 H0937x6mVyB1B7FG0Ici+ng7EwfDh3TK3vb8wHYZ9LxSxUbs9wOSlxbnzucA8pG1rFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D80R2O8E;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE97E606A6A1
	for <linux-perf-users@vger.kernel.org>; Tue,  1 Dec 2026 23:50:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE97E606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D80R2O8E
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f052777c7cso127794435ad.0
        for <linux-perf-users@vger.kernel.org>; Tue, 01 Dec 2026 15:50:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796169003; x=1796773803; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KbKWVhOCYdQVFGilIVUoJSbC0eQxgpcCLy3NFmjCWWo=;
        b=D80R2O8Em/+CiAc0p9r4Mf0hNfzcK8JIK2dHWelFJ3wpeMrqdO3iUH1ooXV1i7/6zP
         ZdPihZn9fqvszg61FlKJcAJ1TTSqwegprUR/MNpWhWITD5jt86NRP2nmWiO78rKEr9XZ
         DAOrLSkQyaaDn2pvKtoacdslKLTDEgvSlIZM5dBYaCS9exya8ljTq8YfZo00EmTgXR9D
         rlvW/Q46H+uTOlxfkfV8+0J7hnhYs/V7nQb/r4p7n+N3WlHRtK24dzX9z89WR/h2vmUH
         mAxw2KwxCCg7Wk0KimdXjIevL8EiPBZfN2Zhz46c/BoP4Dzsf+gjGknGs1tQshBCceri
         UtwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796169003; x=1796773803;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KbKWVhOCYdQVFGilIVUoJSbC0eQxgpcCLy3NFmjCWWo=;
        b=oo0Nur/f/l+PZ6RTxdClPDEBdSnuPaL0CPVFNfnqsz5N/AokSx3kgI6Okt7pfe7hOO
         uP6n9nquMTsVXVUrSXkgcrOJOqoGrrOsb5myKu2N3/kuTK78pX6BmSaWxqwkeiEAP/0J
         W9NFIMog3kl4YQprDCKmSb4aBtc/MskxXXXp/wTyC8WDghX+2YVDp6SrN9oowbE/JIIm
         tqPbqx1tz6Rz9wusdup/pRs2vTWFWLuzHDytYL8NQyLsWdYmc+bUlvp2lYFl9bKag4iy
         bKaY9RRdhGxWCUQ6wm92DKazLd9D+lRdNga6jnndccgm70wgANnLUte31VR5awozTDT+
         TdYA==
X-Forwarded-Encrypted: i=1; AL+hErFFGAmK7dLVHSSZ5bgkF5MXSf9OQwLL4C1qlnR4izKYkCdeFmmqif79SeKhn7qRLqM4nomV9ARLHSubhNE7h9zR@vger.kernel.org
X-Gm-Message-State: APuU4Z+9zBSza1zdv33YmdejO17oVOe36Th/N0FhZ98GeIJmDEdomcbC
	nW1GG5Ws+MQRUpPQWR3AnUVmNWGKh2uIXfqPXQj2nw4BJJgwSn8B3Hh0eE4ke8TDXepgOmz90XW
	tXCW1Pw==
X-Received: from plbaz1.prod.google.com ([2002:a17:902:a581:b0:2ef:d0d7:afa3])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:ea01:b0:2e5:98d7:8202
 with SMTP id d9443c01a7336-2f03f1cf4f1mr411083955ad.13.1796169002632; Tue, 01
 Dec 2026 15:50:02 -0800 (PST)
Date: Tue, 1 Dec 2026 15:50:01 -0800
In-Reply-To: <20261201171413.2289887-3-yosry@kernel.org>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201171413.2289887-1-yosry@kernel.org> <20261201171413.2289887-3-yosry@kernel.org>
Message-ID: <aw9dKX9zu91u2VQ3@seanjc-mac.roam.internal>
Subject: Re: [PATCH 2/2] KVM: x86/pmu: Clear PERF_GLOBAL_CTRL after switching
 to guest LVTPC
From: Sean Christopherson <seanjc@google.com>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Paolo Bonzini <pbonzini@redhat.com>, x86@kernel.org, 
	Dapeng Mi <dapeng1.mi@linux.intel.com>, Mingwei Zhang <mizhang@google.com>, 
	linux-perf-users@vger.kernel.org, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

On Tue, Dec 01, 2026, Yosry Ahmed wrote:
> When loading the guest PMU context, clear PERF_GLOBAL_CTRL after
> switching to guest LVTPC. Otherwise, the host perf NMI handler may set
> bits in PERF_GLOBAL_CTRL after KVM clears it (specifically on Intel,
> through __intel_pmu_enable_all()). 

But disabling PERF_GLOBAL_CTRL should prevent taking any perf NMIs, no?

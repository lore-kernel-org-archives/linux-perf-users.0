Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374011;
	b=43OYWyF4p1kExweXi6UQ0MDKjm55FdwOyJK26OcD46clbDj+A+dZJCpmSM9TArcB9l2/
	 E19y1W+78kpbWjdnUEiLNojtyb+H4ddWO6jsHAd1eenhJA3owUt2P0mY09Lk9Baj9gYa3
	 ZnKWXR82iumCCFjVz9Xk/CHv0YSR0dCHczkrQb5xB7DQy5YQhgBZPONyU5k1CnRppShV1
	 g82x2YaAn3evbJef0eYcRu6HrsAtKRwFn1i3ckPFFLWq9Qxn8v2+pvVRoPrAC0ibLyc5O
	 n1sjD6620HVrPorLKI9okwYSggWGAbxbYy4L+AfbyOVUEjiE3kkVsL1xNyqXQvYhgxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374011;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=+GNrZmYEMO9Qn7Qfoq57UrQonitLkBxqCEg5QJWotGM=;
	b=Nf3r7bet3HZiP+AsfpWyLM5jnPQBGoa5zmUe+kXWKbefn89VXIoGzGR96Kqi5oapm4Md
	 qz8lPtXUzBr3jERJKAeQIlK/rkJrfBuxiyrinbxqmWxCJ1PoNgasuvzrBKo8qME2ItoX8
	 OD5PUwenbKz0oUbygigod1tCWrTWu7QD5q5/iDvd5uMajIDZdX/uNihPJKuThierzVqVe
	 xUInog1wV9k/q6RlvLwQqcOVGnjx3Q0aL98L17A7za7DXKjFW4ulFYu/FJTRuB8ej9tEt
	 b5tVFqMteuBY6DKC3ajCJPBnMnKlxNQDY+Qk8eaItokF/x2ub2dbuTITNWBhERnDCiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=M7cpEKP8;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F0F2606A31F
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 22:33:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F0F2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=M7cpEKP8
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-6dd94f8fa25so1426746eaf.2
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 14:33:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797374010; x=1797978810; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+GNrZmYEMO9Qn7Qfoq57UrQonitLkBxqCEg5QJWotGM=;
        b=M7cpEKP85Ip+oHvA8OlsIT/yFFKrhyOwOCQULMq9OzrT0cSuCEe3iFhajpntXd1V19
         ObmSgw4jv66DQn1gLjt+0KiWWCu+oIAqR5mxmFXVynmUrAJbPbGxeSB+Eq0I9LBegmEI
         RxRyd2ynWfB18HSw6nmDc8L4LG8C3fkBBlhu5IB7nH+s9RuzlHbEYekmDq5FSyQVnl7j
         jKLGiZcC/N548lWR+BzrA7kScl4C4wtrp7T1YzbxONDtNn7+8zjO2b2fXy8PBiHHLH5o
         efGgcy9sedKFK9J6s9sQS4IeU0Pp1x/PgDktsyDDRWSyhAHJ3iBToy436CEW+GofMzUK
         PvMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374010; x=1797978810;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+GNrZmYEMO9Qn7Qfoq57UrQonitLkBxqCEg5QJWotGM=;
        b=vthGU+qlL9i5D+/SuirnnskOz1qAMbr5bfJb8RANp48Fs67HSWvdLSOsnXZxRVUCBL
         K+wegIvQ1S2G7usD4/iHxT+q+6qZ0IgKiycwr3PdXKIdTl4a5o0qqsDCjZuH8jSMadqv
         lAwE9z1BunkQv4yjyZ4/P+83n0BfQrKSccCxvMw01XN//GBnOU6fuHWJOmJNejI5sB0s
         +X7r7VeI5VAi8zAu9/TUaSNnJ7LUVXk9GV3LRaJhv8gJKxOXTAOjjEMOHcPpllXRtGCp
         UH26R4werNBhd7oKV6WYmJk36zDT97w13C92+3p4zR2B6g92UmSefPNuSr3riteqtqZq
         2oBg==
X-Forwarded-Encrypted: i=1; AL+hErGABnqEnV8WoyV0fik3DAqZR2/OLqq5ojjf5Jy4+4mbU0RImu7pFqcJy2S9JOLxGatvoNA+7Tv8C43Wio9bwrRy@vger.kernel.org
X-Gm-Message-State: AB4q+uEQpc05LYSaIZmmcB66LxN4k1yglrDKB7cMiBj5H4ynEF4qjWdc
	9GvBmiMQU3vss20yNXZIz2qu60gem4IIcrll1aO1tWrWOya1nrPAVhyqaGt+ZCLpPaTB/hFlVGH
	nYkgol2AnAcJGzTDrWLfrxY5w1w==
X-Received: from iloo16-n2.prod.google.com ([2002:a05:6e02:6110:20b0:550:139c:f3a2])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:55d8:10b0:709:f34e:e466 with SMTP id 006d021491bc7-71f6e9ce4admr449846eaf.88.1797374009723;
 Tue, 15 Dec 2026 14:33:29 -0800 (PST)
Date: Tue, 15 Dec 2026 22:33:29 +0000
In-Reply-To: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215223329.2819879-1-coltonlewis@google.com>
Subject: Re: [PATCH v11 00/31] ARM64 PMU Partitioning
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Colton Lewis <coltonlewis@google.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Russell King <linux@armlinux.org.uk>, 
	Jonathan Corbet <corbet@lwn.net>, Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, James Clark <james.clark@linaro.org>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

I see Sashiko got a pickiness upgrade. I went through its v11 findings
and found several real fixes for v12, including FEAT_PMUv3_ICNTR
isolation, downgraded guest PMUVer trapping, ACPI hotplug cpumask
handling, perf ctx_time_freeze, dynamic HDFGWTR trapping for untrapped
PMINTEN/PMCR_EL0 with pending overflows, and hot-path overhead
reductions. The FGT indirect-access and HPMD warnings are false
positives, and the emulated PMU HCCD reload item is pre-existing.

I will queue these fixes for v12.

-- Colton

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325805;
	b=JTqgKyam+g5zwS+vXYBOFvzS4DVaJjEcOmlxzkiVoXRHdbk9P3I7YcYzwJwoZQp8Rx60
	 /EKZtKj1NX288Nr8qupQq7WnaqKSrTp+lhVM2sfLNVGppADRgUXaO84yNdsywevGNwXws
	 /Esyd3XFrrIt61fxeHXl0R42A5/BIekEl7FCz36jUrmOAuw65OYEeerzzdLipZQq6V9MT
	 pZ2xDAoZu47C/mskj8NIyjOv4cdcT+nwRXrylUEUAcvhP3Cx18G2tYGI4x7X7TCel/rwC
	 64kltDboOCRbQyRSFpGVit+TGaxEj71EgoYTwlkMSCEUR0DJMQ813rNtXt/bvHCLIEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=PfrwpwzXmX3QZxZ2rtHi0P13TYe6fGxI46QtZvgqiq0=;
	b=zvQMkbryRju9wObvzdMDyQ2EPPUcvbro72APnV4SRtJL173n6DGymkChsXYl8a1/Rpz1
	 VgBeVa1rttf7emdthrjr4NTvqcMvWEHTxBhxDcftgR5+lds89WQSasGHVE01foRSHX3Kh
	 8KZpt2GjT/L1Mas7ZL61errj7zd/8G3sQjDQoEBg5041UX3/t4gSf+/7y9CEECMLZpGI+
	 SoMYb6Jrb5c9yW19udI0Luup+f2FA9qFpa5ekSAGUbBW7xJHPt9dlwsmh6vgaMgwlWoXV
	 BppjYkSLAf4iawl9Ik0J+fvVsS6FsDb/lw9q2z1wcoqLtT0lSAbWohM7yxSh7XrKgYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Pp3Epf4Q;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8A67606A699
	for <linux-perf-users@vger.kernel.org>; Thu,  3 Dec 2026 19:23:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8A67606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Pp3Epf4Q
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-71be386bb06so185935eaf.1
        for <linux-perf-users@vger.kernel.org>; Thu, 03 Dec 2026 11:23:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796325804; x=1796930604; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PfrwpwzXmX3QZxZ2rtHi0P13TYe6fGxI46QtZvgqiq0=;
        b=Pp3Epf4QrvzgeHeoYYuZXhjPlI7JFtM5YNszmQLuilNS/DG3dW1QGRRnClklvC8gsW
         0ljcAlO4PxDhpQvwxEXQxEMDAYZNSnlB7yj0ap5bHjjzQDVTXHzRzlmwea66/6wbtv+x
         6PVnxHKOguHnTLhb7j20WybvjwTGDIw0HDL15r0kzgdH7OPMbMtzR4+JVNDqmXd3mQbz
         PeixTxQAzrlpXDc8BHdZwG08j8qwvU3A054bPGS0AI7rjWIJfoXo6YmfRK/8lxFvlq8Z
         ajMnPKLAtIPmHBsWtz65y2D2iY+TkJo99dq9+og/S1SnrmyNcHrRGWTKHNujjJqa4wdr
         OMFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796325804; x=1796930604;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PfrwpwzXmX3QZxZ2rtHi0P13TYe6fGxI46QtZvgqiq0=;
        b=KRKim2s/aClLPXjbqblVxdAju53LVmkFlmSTPKRIfPp66NIm7nw3grlKfoTczkm/SB
         SRa4EIlHR+Y1EcYeIXONiE+r8yZiRtX5DPDFW8tvBN4TvuMRNhuN4iXGUCWL4xMpY0F2
         kcxPE3fz5Ywjas49MU/dqaoNlKdbawmPFcPGCGvE2EF05dIoGV3fpsOjcNIQj8nmvJbL
         MGSdyCP+V/twQPXpUJPE2a+rh17Kz/u/+qLI6HyzRQHiZJ71i71F9w2DCxquC9RlQ6z9
         kpg9YByE0CdoLp8mDWcGbo/U86OucHLuuIvF2FBRRMKM2TVDnRlO0rR8VGZJKuayXZ5x
         rrAg==
X-Forwarded-Encrypted: i=1; AL+hErHJ0NzEpRdB8AZL0+HenDGCb0fB3+RF4+wf9zSKhNenvSbmgU6NbKvzQN9wdiunCgP3GYlzQoilExaWzSfJ0iyA@vger.kernel.org
X-Gm-Message-State: APuU4Z+H4jtQm1O5k2Olm2O6mECqsh4LQlLlyQ2HRXStLSjeo4EV9LZ4
	TceySLJ1KSukGmB3k1EVSzE8K4EVRHw06rACL7Wo2QEkekBchedymGG4L9lO6WtLewcrSeoRpbG
	1B9Ey+P/1ITQczNg308ieBDnLnA==
X-Received: from japw3.prod.google.com ([2002:a05:6638:303:b0:619:df4c:2d74])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:a75c:20b0:71a:f235:d69d with SMTP id 006d021491bc7-71b3957d96fmr25961649eaf.71.1796325803463;
 Thu, 03 Dec 2026 11:23:23 -0800 (PST)
Date: Thu,  3 Dec 2026 19:23:22 +0000
In-Reply-To: <aw-aXyxQlurQrbuM@kernel.org>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261119185215.632334-1-coltonlewis@google.com>
 <20261119185215.632334-19-coltonlewis@google.com> <aw-aXyxQlurQrbuM@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203192322.2294915-1-coltonlewis@google.com>
Subject: Re: [PATCH v10 18/33] KVM: arm64: Enforce PMU event filter at vcpu_load()
From: Colton Lewis <coltonlewis@google.com>
To: Oliver Upton <oupton@kernel.org>
Cc: Colton Lewis <coltonlewis@google.com>, Marc Zyngier <maz@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, Jonathan Corbet <corbet@lwn.net>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, James Clark <james.clark@linaro.org>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Oliver Upton <oupton@kernel.org> writes:

> On Thu, Nov 19, 2026 at 06:52:00PM +0000, Colton Lewis wrote:
>> +	guest_counters = kvm_vcpu_pmu_guest_counter_mask(vcpu);
>> +	if (!test_bit(idx, (unsigned long *)&guest_counters))
>> +		return;
>
> That's a KVM bug.

Ack, I'll turn this into a KVM_BUG_ON() in v11.

>> +	guest_include_el2 = (val & ARMV8_PMU_INCLUDE_EL2);
>
> We have the "kvm_pmc_counts_at_elX()" helpers, those seem like they'd be
> useful here.

Agreed. I'll switch to those.

>> +	if (unlikely(is_hyp_ctxt(vcpu))) {
>
> We can do without the unlikely() here.

Ack, will drop.

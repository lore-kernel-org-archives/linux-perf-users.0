Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796322688;
	b=21X6Jnaebmi7IZRf2Bpa+kFd6NptId+vs5RbJqMa1CFU1560z/mYqTIN3JoybBFAUXPv
	 MdbJ+OgFbDnyy0ye5X3FwQbnV/K9AOWFhFGG6WwXIe8jIUroD/GrZTzYCrHuSNHT21h/F
	 SWdxSPjUFmvVf/2ON9a/ITjWfeNp37GtVV7KHUB/quTf1AL/gewz3LErUGl7+Kz6zfHVd
	 pX6SsKy6ekFR3LyN1ktskKc2EVtBpcFpIHLVKxDLtAMeyF0p8LESMbYENQcjzPER5Z1rZ
	 5dXo9c9o4ekS2kdfMjPtN+1uRlMCB1NZQEWpvKtPz6917wTaAPNeRMX6dvDd62j+P7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ahGbymhhuiQrir7Hyi1wd62LQQx4IH1kWn6O+5LzY4k=;
	b=3N+kmqpOfrcsb1xd5kHYRD8I3J/mZ2sxPfDbFRbePtJEOwcp0IC8HKjQrRchcwAXGvlw
	 rchLNOF+oL7V10TSEdsNS1KgcsrcGDHDjXuTKtwv7dY3ERLvW3NzgZp4B3ke7/sS7Xv3f
	 7THbo0z0wcbpKAWiI90TdXIHbnu532LMZOn2UfVUzCCaZgn0YgexI399RiiHHhfkx5A7y
	 c7v6lSmuXY+HsdaUD/Lo8YbWlB9FzF5rHPdcrd36TCPmLymkeKSIDy6aE5P1OzOdL9GEH
	 XapYFEy/ou1eFuJ+cFSxfVkkiy1J8DhnWNDRhNhOfZe5NpCP/QfwN7pPvWrgZGvxddQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XWmOsIiV;
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71F2A606A333
	for <linux-perf-users@vger.kernel.org>; Thu,  3 Dec 2026 18:31:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71F2A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XWmOsIiV
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71bce33c4d6so28456eaf.3
        for <linux-perf-users@vger.kernel.org>; Thu, 03 Dec 2026 10:31:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796322687; x=1796927487; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ahGbymhhuiQrir7Hyi1wd62LQQx4IH1kWn6O+5LzY4k=;
        b=XWmOsIiVPCi0JUYQmt4r8HVyhop12MvAhOhfeEDX/wGVt2s1dztCKarf1DiXT2KYsV
         yVyZ19Khss8n7pc7zdUGI1AIfidKAg77rs+XZEuqLG01wUQglq63Ip2Stykbz/AaBga4
         ymUu1f+TwOXfK8m7U8LdPW1/088PfT+5UBFBq8Unl6RVI1PUaZt1VuspNy2yaJLqO5MK
         2xQYR5/c51Uo1v4WyUOVYmqLld4x0wWQPw+elVJNgRdc0EyrV2CQh3wBt/7vt5cgk3C6
         RSSfsOefcA9NclLHyTriefstKmMXIHySiaFwGTcR8nkhpfmoeu1jrzH3KYm1jra6KEXM
         mD1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322687; x=1796927487;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ahGbymhhuiQrir7Hyi1wd62LQQx4IH1kWn6O+5LzY4k=;
        b=xSY/CVwT2Sn8qB/aZt2b37zrHmmgRExIUaCFbdOIJvPxeE1s6rkqRRbtYSxwEegTNg
         QxhlvHBNpL4MKyb3eGqHCX6U52IRKAcTVBsM5vgT78savcYmidnjqd/TrC5OasD67dlu
         enN/XoCOAz791dFoOmY7M2mUWxnsiQ4uJg1INCg/dZVAufcn11hUIVFR/qbkHWY1m+/G
         hNt+BUnGYXPoKHie11gHnN34naz6BP4VSdYwKxUIMxztzBncawfLJXAwqpvkY6JlwnY9
         wJ4Vc/30IPAvh4BKqrjfyEJ0av5e5ADRrbBBL7zhns7kOpQcRQjr76L2DLTVECd1B01W
         Yr/A==
X-Forwarded-Encrypted: i=1; AL+hErE4MIfS5ijLXJSccn34t4tKNwohfssf6aCCGp3/0EwCVtmWWgNKpyl1cY34R3WuPo8U8BlKHAImW6XAooegs2xD@vger.kernel.org
X-Gm-Message-State: APuU4Z82Z2cKzCY8MrH+CTETt1J+2P17g1rRZyAwZ+xbanS43yiWzHHu
	lCRJohzJQEffC+712yrw8+iixMXT3yFi6zcWoUDXKp4EB0GwC8BDFoG7r/a/J1JqMzsoHvMeIuA
	ckFtQyBHbTHzOQHEPubpz0x4aLw==
X-Received: from jabdp35.prod.google.com ([2002:a05:6638:1ca3:b0:622:bd1a:1ecf])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:f026:b0:71b:d0b0:4d54 with SMTP id 006d021491bc7-71bd0b050d6mr7082562eaf.69.1796322687074;
 Thu, 03 Dec 2026 10:31:27 -0800 (PST)
Date: Thu,  3 Dec 2026 18:31:26 +0000
In-Reply-To: <aw9iUehGO1w7zQ1J@kernel.org>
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
 <20261119185215.632334-5-coltonlewis@google.com> <aw9iUehGO1w7zQ1J@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203183126.2133556-1-coltonlewis@google.com>
Subject: Re: [PATCH v10 04/33] KVM: arm64: Use nr_pmu_counters in kvm_pmu_implemented_counter_mask()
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

> On Thu, Nov 19, 2026 at 06:51:46PM +0000, Colton Lewis wrote:
>> As a result, when kvm_vcpu_reload_pmu() services KVM_REQ_RELOAD_PMU
>> while the vCPU is at vEL1 or vEL0 (for example, when entering a nested
>
> vEL1 and vEL0 aren't real things. The only virtual EL that we have is
> vEL2, i.e. running software at EL1 under the impression that it actually
> EL2.
>
> The patch otherwise looks fine.

Ack, thanks. I'll change this (and a similar reference in patch 16/33's
commit message) to EL1/EL0 in v11.

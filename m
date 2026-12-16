Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797414612;
	b=3rZPOJopMlWjtJwGqzqnQflHdrafN/Noblx/53mjR5LjBNPtJy5BeN32whCnmFo60aWY
	 4kctsE0+WUiOJvGeo1saq6cx1cNtlE+HugBhUf3U6VlBOXn2TWhUvoBnfgLnHhWcfx/6i
	 T3fJnEFLkqZdq5CJCM6I4Dos3MUKx1Yd8tD/DKPFNTQAB6xvPTErOxUULWTIeBI38G73B
	 FZGFFky4Wq9Fc1gAbaQUOcODqjjCYLlCDck/ufNGont/c4LD3cl4n9IU+9F243DvS6DnE
	 mhyVp6T2Fzrb5QC0S4BVc4WAdIfhC1LEdGclXVNzD9Ks2nTl+6btpYeStQZVWiXPw1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:In-Reply-To:References:From:User-Agent:X-Original-From:
	 Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=OmfG12IxVggjD0zLWhdH9HD7udKEV6LFHgb9DbLx8y0=;
	b=gyGMEFGwgLpgk6mOIBv/CeTQec4SWTfeZOOQdiUSiws00uH3wAbG9nkkIoYYqiXk/c+w
	 hhbRV4tDfLnneqAOkvY0oVXRIKbpbqFiqehDMeSKEVHerswRz7EfFxQrVXvaPmK6hk9qQ
	 qUZb1BFUcLW0AGjLtgo8IQ2BF/thgsVaHMQKOWfkXqahKjnvIkq0Et0NeJ/ckRVm7y+vm
	 n86VWI2fiT+LbJ5YOrsI3EfQrVCz6FWovbHkhsf+kuRI0GAodhIXE7RlHfoqHM2hb2OFj
	 5g5Gb3GshN64bzkeqw14kRw5oOq5nXdiqoWLo9bdxAVebk9BE9PN6L5EzxanVHc/Sog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=eZKa3pwn;
	arc=fail smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D05A606A324
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 09:50:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D05A606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=eZKa3pwn
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b30cbfa628so13247427b3.0
        for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 01:50:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797414611; cv=none;
        d=google.com; s=arc-20260327;
        b=ihmxF4JGteCrlT7kNIKFe21KNIiZM8xCtPQO01Osfkk25s6Z/lKS9PapZmv1euN6ge
         qEnrB6kYzDmD3JLimvHtfltTRYIwRPDGPw6JX1WVvmT0NVw1FS6W9DvPv3ylP8ASF6kg
         oKFvJDnjSHYbqCBAHAIfNxZqCUc5loRlq5Yd0McFA/tTirCaokWmvjClyu4vh5sK6bH+
         +p277AHL+Q6Mb0p4wdL2VM3lBy4zmTGDLq0AklLOE9m4dc86eWwMhX5Bam/cu9DiK8YM
         aWqp7man5IcK0vTwOq2QqnZ+8wh23V/4+nR0VvcvMjLTgqLlCN1GlM1x0uvbpYb5YPYH
         guXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:user-agent
         :from:references:in-reply-to:mime-version:dkim-signature;
        bh=OmfG12IxVggjD0zLWhdH9HD7udKEV6LFHgb9DbLx8y0=;
        fh=IMAcxc1tc5mcnKAAehMFY+QW+Ku3moZdVxpKHNo7vEo=;
        b=cpDeVmKN1fS+kQzh5EAOqg4nRzZJIgrec7TCKlT8KdFXutddmSz0wFIgXDhoI93CP1
         VDVg5VlnTLonbZmD5yV1SRfANfp96F9D/UiIcA9b9nKnMWhZA4UF6LwqizB9znzYlITi
         zz5Dau0Gu9ORfIOnsxqlkMjahLqGIMW49JQtS7IU3We47JJ8ZGmQynDZrfymNz9pMKws
         Kei/x9de2lVy8P60NaxGO/RdwzBKkht/7tG+I9S+ULBJO661DkpGKeS5t8T1kFcWnwBO
         N7q0ViqFcFEZcZJmzoekljUSMQTr0AiM1ZpObCS1UociZPE2SzJW2vRhacdp5TDDPpt0
         bNLA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797414611; x=1798019411; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:user-agent:from:references:in-reply-to:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OmfG12IxVggjD0zLWhdH9HD7udKEV6LFHgb9DbLx8y0=;
        b=eZKa3pwncl3e0AARSw7sl17L6oR7ijQuWU9Y0kZW6bDn5NbpPRHyLW67o5fpAlUpEr
         E5SeGrEP5o7XBlv1YEWzB5968YBiuttGm2lF0loxnKiLKjK0BLNAm3pymvZDffmjnDvS
         cFqVUOB3VkJ6DleALlV3rXkKvg6ykQ3BLaIvrC0apPFGQGTEbXjbnT8rQw4fGFtMRA5a
         zj/2zox5X14YWEAdJz5QHhvrfwenV1pk7LokDzTPOM182aDfPGufmoL7GBMCooi5cVg8
         AG6h0BPxrTvFYGDl7esb3snKr0oqIL2Fq9rBpmingt8HAykmzP5Am6mhKIRLj0roul6a
         zNfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414611; x=1798019411;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:user-agent:from:references:in-reply-to:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OmfG12IxVggjD0zLWhdH9HD7udKEV6LFHgb9DbLx8y0=;
        b=UW204d5VQdAmPQSckJMfbuQZ/L1cDIeXvLPByFHpnEg9tc5udGaxRW9NEORaXfdcuK
         0NkD7jZiqAEBR+bNQ0yTdoOQUNRg8v7b8d/SO+WljKTqX0gEjtx7hn010VNKq5i3hsAx
         m/owFyDMhQb++c5Eo1pT7qzYDuosrsf8GzWGcxAVE4H90NVUSAPljqBTY64b34Wukvjn
         FASgaT1aeeM6rHRxCurW+ZmT6uP3ZqGD6F95LxTc/qMUsEYcJ/9cllxTuHyNHdvsuqbP
         veerBaJfrBrhvCc3wB1XYpsLhHK/uHe2oT+SZbaxuM7m31XEDJa5fHBCdaa4e6NT3R2h
         2sCg==
X-Forwarded-Encrypted: i=1; AL+hErHC0VpHcAI0B1npdj6MXLLhqL9EHqxB43B70tQXFadpnBh4RprT/BIuUXxkXM1X+7oNzH+k6BoJnzz2DlRGmcLl@vger.kernel.org
X-Gm-Message-State: AB4q+uFmZNjUXVzGhytWGsqHROGauzzacs9KyAxWjWgR3/C4AzG2cCv7
	fDl8birMJMqfIOoJZGPtrZfwsqwQ3On/Aw9CuHxW4+SglifU6lvIXxJUPPhKcSDd4O5OUQTN93g
	LYfRAAJBqQh+QJnSCgzDmYc8XX+21k50bR+p0HPLyJA==
X-Gm-Gg: AZFdTZcPWZrRpFWUTZOg6sTDDSHf+3f6vma8v6u7wZHQ/CSTHvvbzd87w1PzPZcjbXv
	7TVzQrsT5rKZwAmE5Ysyt1sYM9UmpbbqqCtDNknV1uk2pRoH8c3ECF0XdyVgPQPFidWgSiPJtNs
	n0ifP5yGbaJR4Qt/1ddLXgwZN+O3V85WfbO/pMoWW3jfe1Emj52amWfOGE6u+DmvQnARZZZVsHV
	IBSgrd5n5RfdDL3xYa7x/AUo8uozFxqvXiwh6Kp22WH+By71P0oCMRVNRsJ48VjgK9f4JQlm8nx
	KaE1t322oqN5Ho+FI7QqN8hiEYX7mLoEQ+HDjr2KD5KtnpFGgIpAUR1a+KRVpw3QFz5tlBpRCTg
	2w4gx3ySo9PhP5gqYWC1NM8ZOc3BbJZedAGTRL2KaMjPbRNsJX5CP49ZOsR7W
X-Received: by 2002:a05:690c:a213:10b0:8b4:ccfc:e38b with SMTP id
 00721157ae682-8b7bb0fc5b1mr5770027b3.24.1797414610871; Wed, 16 Dec 2026
 01:50:10 -0800 (PST)
Received: from 44278815321 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 16 Dec 2026 01:50:08 -0800
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
In-Reply-To: <9bb9b397-71a7-4e9c-9c21-977edf0ccf5b@linux.dev>
References: <20261202070003.42491-12-zhangzhanpeng.jasper@bytedance.com>
 <20261202070003.42491-14-zhangzhanpeng.jasper@bytedance.com> <9bb9b397-71a7-4e9c-9c21-977edf0ccf5b@linux.dev>
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
User-Agent: Mozilla Thunderbird
X-Original-From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
Date: Wed, 16 Dec 2026 01:50:08 -0800
X-Gm-Features: Aa3M54o_dyr64SMpUSK84_YJdOqQJZ4_4mlvZnputBR6KtGNhYmXyWUtC8w64Gc
Message-ID: <CACnXVncQZxm1PovnN2D8sV2WL+eos_cCh-NW1vurc+iO5uKCoA@mail.gmail.com>
Subject: Re: [PATCH v14 02/10] riscv: add support for SBI Supervisor Software
 Events extension
To: Clement Leger <clement.leger@linux.dev>, pjw@kernel.org, 
	himanshu.chauhan@oss.qualcomm.com
Cc: cuiyunhui@bytedance.com, atish.patra@linux.dev, peterz@infradead.org, 
	aou@eecs.berkeley.edu, mingo@redhat.com, acme@kernel.org, namhyung@kernel.org, 
	mark.rutland@arm.com, alexander.shishkin@linux.intel.com, jolsa@kernel.org, 
	alex@ghiti.fr, irogers@google.com, adrian.hunter@intel.com, 
	palmer@dabbelt.com, james.clark@linaro.org, will@kernel.org, tglx@kernel.org, 
	corbet@lwn.net, rdunlap@infradead.org, shuah@kernel.org, 
	yuanzhu@bytedance.com, yang.susheng@zte.com.cn, conor@kernel.org, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, anup.patel@oss.qualcomm.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Cl=C3=A9ment,

On 12/16/26 4:51 PM, Clement Leger wrote:
>
>
>[...]
>
> Hey Zhanpeng,
>
> While developnig tghe KVM SSE support, I encountered some crash when VS-
> mode is interrupted and an SSE event is delivered. The problem comes
> from the fact that hstatus.SPV is set by the SBI when interrupting Virt
> mode. By doing so, if the SSE assembly handler doesn't clear SPV, if a
> trap happens while in the=C2=A0 handler (page fault or whatever), upon tr=
ap
> returning (sret), the execution will resume in virt mode and it will cras=
h.
>
> The fix is to clear SPV when entering the handler:
>
>  =C2=A0 li s5, 0
>  =C2=A0 li t0, HSTATUS_SPV
>  =C2=A0 ALTERNATIVE("nop", "csrrc s5, hstatus, t0", 0, RISCV_ISA_EXT_H, 1=
)
>
> Also, try to do that as early as possible (ie right after saving the
> registers so that any trap happening early in this section behaves
> correctly.
>
Thanks for catching this!

Since the PMU counter delegation series has landed in
riscv/for-next, I'll rebase the SSE series and post v15 before next
weekend. I'll include your suggested change to clear SPV early on entry.

While reviewing the entry path, I also noticed that we don't
preserve `htval` and `htinst` across SSE handling.

If an SSE interrupts the KVM guest exit path before KVM has saved
these CSRs, a nested trap into HS-mode could overwrite the original
trap information.

I'm inclined to preserve both CSRs as well, along these lines:

     /* Entry */
     ALTERNATIVE("nop", "csrr s1, htval", 0, RISCV_ISA_EXT_H, 1)
     ALTERNATIVE("nop", "csrr s2, htinst", 0, RISCV_ISA_EXT_H, 1)

     /* Exit */
     ALTERNATIVE("nop", "csrw htval, s1", 0, RISCV_ISA_EXT_H, 1)
     ALTERNATIVE("nop", "csrw htinst, s2", 0, RISCV_ISA_EXT_H, 1)

I've run some basic tests with both changes, and it looks good.

Thanks,
Zhanpeng

> Thanks,
>
> Cl=C3=A9ment
>
>
>> [...]

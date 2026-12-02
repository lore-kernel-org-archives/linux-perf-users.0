Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796182176;
	b=1mwfJwmXhpCLKtOj9dtoi0H76iyfihzU6bmNQ9prc4075GOrIvtdlVfIrMHYd82yDHMx
	 /7tBr4zi3SQf2ykIYpO4FgGa8RTBaAoEhrvbovdEfebS9dwPRvD1KsWa8Ox+brYxRdfIr
	 22SSL5wixge0LBX4l880Dz116XBt5Hynu4km8q0IwTOzc1EMQuHrxFp+uPfbj7rtLpBAy
	 /Tv4WL+Wxjnd0uPkZN5fspsZxlmjSbB/rkrPJflD9RC9gJLTWOSBqQQDCWtA2wypCM4S/
	 MQQQuDsEUomdmErOq1+9K04Z410VfT0bxcp8XQhfkoza5duufAtyCeIuhGyfW3e8L5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796182176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:X-Original-From:From:In-Reply-To:References:User-Agent:
	 Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=iB7IOc3LxqkZzf3DgwWQFh1dTGj0FgvwC+98l9AIeyI=;
	b=BU4+zJHLZp1265ASqAJnVf6vp3tdKBmrK4Y1cdR+GCxCp4Ks4DVTkT2KIPq8X6yjsVwv
	 qIS28+pTV3OIVVXBdjbuQhGQHzPnZ0nCgKJkpYbB+Fr+zATXW/Zb6tqkIle3aVQ18ggHm
	 w9E86+vQdBqY2Il7F60U0qccAtnyj8rlcCINiY4vGyMHYOH+ThV1H8aKhIyJF1olw7Ppc
	 QH4ezUbA5dwKIQCezLBQl+sljiYhvPaMe/Sao2SKBlkSuE0ylQ8cncNvKAr8WEvHnawD+
	 LRSvQ4cREHUp1kEaG0w0tnm+35yTvr/cNEBcuebCe1qDqbJLTw60RAGHaWoRl+dLo2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=MvTa9N2C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 413D8606A322
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 03:29:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 413D8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=MvTa9N2C
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b51389f58cso138404997b3.3
        for <linux-perf-users@vger.kernel.org>; Tue, 01 Dec 2026 19:29:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796182175; cv=none;
        d=google.com; s=arc-20260327;
        b=ess3MCB+75go6LKlBnTYtkc74kCfU3QpPeNZMZYcOd7OVV2bxhDXavzAS+t5TXMaXU
         2v3xA4MgcptIIhqqxnzKw/zvPBau+HaF1vj93bmFyn2fpTnmS0gsLYEpS+rfXsZvK8U9
         lgF2g7NJXLKnmTy7UBOy5cnD3jzCWxlTmcZO0CPGyTCbKS72C89MhOoJFs5PTfX8cA7u
         ZDSNtPo7UUBerwlzR6pKU49NZ/FW7oPe3xTrqRQ74PspcvsipA0aP4N3i3hcg3YwEf35
         u2Eqm+WIwUcQ5M095pSEbG2TYpH0MQ4Uv87X+7AZ0X7nQ2rcl0Puu2Y9HwSAvmHBCoUn
         SM1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:user-agent
         :references:in-reply-to:from:mime-version:dkim-signature;
        bh=iB7IOc3LxqkZzf3DgwWQFh1dTGj0FgvwC+98l9AIeyI=;
        fh=8CWWEiDU2C2dMgfDK4YndXjkMup1VNDAVPOYeHJaRoY=;
        b=MQLFZ/DmbXhay00YuqdU7jDDtGjDkp5yG49i6fq2z4F5vbblVV6jdfit0fywEK8NGu
         6Vtx0jdqzPk/C0PwojxXIGgN92lrWs5mVyYRTiXGZfwnddWXRvsP/6oxiOHwYneC7/ao
         SEyQ77NPQOV4IlWvUyatiiNOU7faLpHAEtay9uHd+ip6BATxGnOoBH8IfnScXY/8Z0os
         X28WGA1HiwvQgwxrfzG5yQbAAAObVTrOK3SQVHFPPYM/4sMeI0vNtQd9h1jVCx+ELfNG
         R+cogP+m/Q+7dXrUwbxYSRZ/0rkYwNrfQHswTAIvipnqhi5kJrZsMivWZgkhapIiFFPb
         uSKA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796182175; x=1796786975; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:user-agent:references:in-reply-to:from:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iB7IOc3LxqkZzf3DgwWQFh1dTGj0FgvwC+98l9AIeyI=;
        b=MvTa9N2CQchTSgBqfae3SksusOVcrbAlQkxBgDG7nzALvlc/DHWD4opnE6KX4AF+cj
         mxf76oDUjnHccKmEI479ErDPzHKtMduW2KGPS+oliJLz5r4ySw4ZqA/RLP1+28mPFks3
         TkWFWlZuu1BucQN7GzrFvf2Hy03d2pngw8kpBQuSyrEjeOMbT1/wxF+VpWahurmp1CTC
         sqYr6ZjlDtxOqubSUwRJMeUegfxI1xHswx75opjzT8+qTQvjV2JM2fEgRoYDVj0jfCxw
         Sn7I3XEjzrljgsnJHvn7veBYqhaqzq1nx4LFwTCFAJ27ee10oddoC7Moel5b+VP5uPsM
         jK+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796182175; x=1796786975;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:user-agent:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iB7IOc3LxqkZzf3DgwWQFh1dTGj0FgvwC+98l9AIeyI=;
        b=1kIUyX1Et4Yv1ewUr9wfdyjmiUvV6DQoIr1qoT5oTGw1v1uyNejFnQrgiuRa+kBKjo
         puOzB5zdenY85HqDLWWc1r/UHPBzoC9BtHcwafC0SqJVGPbqCMAbLzvrBhb4Y9DUyeK4
         u2Tb4pYVhZeKCPZZLXFs/CFgn+W8rv2yzk2ZMZkBvz0QG318zpxRYMbR414YzSykFyC3
         in7I3b/WbNp/L+z86JIZX9AO26vHfKdcy7cZqL7rnJd9Gg1cRAs5r9T7eysw4Qp8+kRv
         1Vzm1vOSXnj575aOATMx0pEzgLE2kv+5RftAm8drIuzw3suos+AhLssX5l5Ob6P3Spu+
         kbEA==
X-Forwarded-Encrypted: i=1; AL+hErHgF00mXhf0RWtuRvFlxD0w+EfLsqGwvGINahqSC6bfWQsxf571EAQSDd5q4STsEBJ/KNHxUDabUViWgFLMumi2@vger.kernel.org
X-Gm-Message-State: APuU4Z+pKtL8s+qNtfAtTeN7lIJqAZTFj41nOIM/9nTR8dgd/nALKl+r
	fmajN6+T4L6bhuJuXWPQ6QPfA2Us2AsK8C2sTQGFOHYPOTGf5EKKTaWq3EYr6r2Vm891Ub81UIE
	Nm7RFqRBPs5tGbcWj2/DJmoTdfo2GuGDtobvb41B81A==
X-Gm-Gg: AZFdTZdCHzH7X79DR9FjRJioTzLmm9crcXiBBWQ+iiYKxkYIxEBvTCs1589Z83MJz9I
	ZvoQo/cDYQTYkeZH0KAHh2hE/5ZtAc3GE8rEhrnOQ7ISjTfpKYjpWjpe/q50Sf8VRM2RkvyS82G
	WvktELILId8XEz4/Q8vLtdnqJd5NSfvd73O2WspxYzDuv/AFTZBi+KMwlAi6G/YYhigp1SLdk46
	bPiUeP06KFQbMWxSMnz/Zpx8QWxpX6oa5T3S3//Obblu92UaXxdgzYKOSIwOxLrUGTdAotp6FKI
	QTe/6OhN/LTdV0gJ2exgC7sed6QwYGUhg11tZxWnCWABZMV9mi9F4KdNQUZgwGfQXP5UUAtVfEW
	h4vBsoDyk1Ki8Z9cn7LpWdgwkF/HACOhnypioUQ==
X-Received: by 2002:a05:690c:3505:b0:8b4:d8f1:cc92 with SMTP id
 00721157ae682-8b5204bb88bmr140281087b3.60.1796182175115; Tue, 01 Dec 2026
 19:29:35 -0800 (PST)
Received: from 44278815321 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 21:29:34 -0600
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Original-From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
In-Reply-To: <0305b6b3-8292-4a4d-a473-dc26a39beca1@linux.dev>
References: <20261119120824.13969-13-zhangzhanpeng.jasper@bytedance.com>
 <20261119120824.13969-16-zhangzhanpeng.jasper@bytedance.com> <0305b6b3-8292-4a4d-a473-dc26a39beca1@linux.dev>
User-Agent: Mozilla Thunderbird
Date: Tue, 1 Dec 2026 21:29:34 -0600
X-Gm-Features: Aa3M54pYsggjxD4MnuK4XStoCyy70WYD52t0R12pUj2u0KmvwpQsbkCzTw6h-bQ
Message-ID: <CACnXVnc=j1CNvEcsq_1nrMyV+L-mfvg-AEh7=UHrS+wKRXnNVQ@mail.gmail.com>
Subject: Re: [PATCH v13 03/11] riscv: sse: mask events during shutdown and kexec
To: Clement Leger <clement.leger@linux.dev>
Cc: cuiyunhui@bytedance.com, atish.patra@linux.dev, peterz@infradead.org, 
	pjw@kernel.org, mingo@redhat.com, acme@kernel.org, namhyung@kernel.org, 
	mark.rutland@arm.com, alexander.shishkin@linux.intel.com, jolsa@kernel.org, 
	irogers@google.com, adrian.hunter@intel.com, james.clark@linaro.org, 
	will@kernel.org, tglx@kernel.org, corbet@lwn.net, rdunlap@infradead.org, 
	shuah@kernel.org, yuanzhu@bytedance.com, yang.susheng@zte.com.cn, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, 
	himanshu.chauhan@oss.qualcomm.com, alex@ghiti.fr, anup.patel@oss.qualcomm.com, 
	conor@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Cl=C3=A9ment,

On 11/19/26 9:44 PM, Clement Leger wrote:

>
> Can you please factor that out in a single function ? both functions are
> doing the exact same thing.
>
Thanks. In v14, machine_halt() and machine_power_off() both call
riscv_shutdown(), which masks SSE before powering off.

Thanks,
Zhanpeng

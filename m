Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798516410;
	b=Y8iFj5j9rvXkTACPFfDwzoMzjJpPcXwlnki5RmUpUSHQupn/+CO1HLhKDjGmbXkZWRqJ
	 IJnzQbJ7M9Hjj/+hxbhq0HteBX5PknKng7KIox7pVWnYA6Gw6GU38Q0xRh26YACR4FVG9
	 47pWZYFBHRlCHyxKicwa7rG1yVsnnMw8XX4TLCyqudG2//KAmy+EXcalv+bqdl4sPU3JV
	 JOcLyT4ZF9ASGhw8n3zAcCLv8H1kBXf1JEXaYNXMg226CKFUx+RRJDZ2JZGbK/PiwszsR
	 c5xVCOZNiEo5LJw4cE67BZ4mdb1Q1owHQrz1my0pn0eC8I3Dgm+Sio8qih1Futz53vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798516410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=O8rI3iYAjsdDt5DdkC1oYSY8l3K/m6rECXtVZfrWhJk=;
	b=B6WrxYj9DXgyzQtTZ6PwjNmkJl9/wOUsFHr2naCBfM9qMPkH1hN9x6thlU3D1HsrkD8q
	 +clsdr0xq7+Fyo/rKNPASyUcCBJnpLC6ICf5SBcWXXU0tmsKuOx0bF+twlJluegQOAdbF
	 vmolXdZhFFfb4FfiKRDGhK6+4V2bTe5eFahNr13LKuQGrMEOFAdnBg7Sh/35SkAApwSN7
	 dfRHIxpV28lmArYOvXB19Z64g2sHdJ/AycRiefC3sluC0o8rf90ZLkGxXTMLHwrLPTK2A
	 4QeTd7yirGS9zhlGhw2GXL8eyZqVO4e2wBcxLPRMs1StnlOzNdCXaQpHbs998FptS+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mZ8A6UuV;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D108606A330
	for <linux-perf-users@vger.kernel.org>; Tue, 29 Dec 2026 03:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D108606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mZ8A6UuV
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so51836245e9.1
        for <linux-perf-users@vger.kernel.org>; Mon, 28 Dec 2026 19:53:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798516408; x=1799121208; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O8rI3iYAjsdDt5DdkC1oYSY8l3K/m6rECXtVZfrWhJk=;
        b=mZ8A6UuV5w64lJW/fBqS5OSZNAB4GssOzweu2NxkE5n8PqcuqHCLB3DDKHDyZrGlJ5
         OlwV7IrfqhBZQKX5u91vROeyD7H/eSa7oI8uiC3YMLh+/JODtJXgB14LMbXJ2xmnOH/G
         PiORt+nKWWSPSZwT3CQTxpEh7umleBQV6HyMgQlZuWV3AXum7a//Ipx+kf6QVJLRwA83
         /Cmda4mmTG2Dmgsx6eTujhjxeq5txWGDCooIzDbNZ1CHYUljl84JojkezyjGL+ZbeGSg
         Fv2jhrB3c1ZHYaRBTzM5Y10e6g0MUKbe7DVZP0gqsZCQaOId0i4yZJ2cfvTpZ4RHcIIk
         so7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798516408; x=1799121208;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O8rI3iYAjsdDt5DdkC1oYSY8l3K/m6rECXtVZfrWhJk=;
        b=gtTpJkhq+hxyTfamigiIfTlGLLLEAhgRudM+V/t4Ey/bSyW8q3qVNsyz4ymPyMXvge
         aO8rB6qc8uiWJDi6SFQJkFXyvzWDWomlmEcWuzoGFnW9lLelWymZ7gNfno3wYpI7B7Z7
         h5OkA9X3tE/hCz4DG0PK8ZBgalYpo9jvVY/4aVu1kGK1cJG+4n7iZm69S2HCgo50WvUK
         ZSsKLLLQLlF8C1aaun+Uy93GVx5AsCZ9tfJe4Xar/CXq5j68PqpdssRm4yclJX3lcDjR
         K8OYi1XYntU9RU8sC9STQlANTlJ6Y5QTZ8BJ/GEPnA2qTtY9Zcfq42nvvIYzg52HAs9G
         7N9w==
X-Forwarded-Encrypted: i=1; AL+hErGZ/a8rRxaBmZPKI/dZ8r36/TUxZOisfVrryc5URqN/C5PyWGlqYZEKTfVxQ21LqnYY26N6a+bDu3uoJUssOtFQ@vger.kernel.org
X-Gm-Message-State: AB4q+uF0CEy2y91pNGTL5iFveVFrp0nnK8i4RIHbxwESuKw9B/F9jQQ+
	9t0kdRwBiSkWwHmH7SiqQ3SI3AZqasT/7pu/gzZfXp2p4kNXZCfrAfQ8
X-Gm-Gg: AZFdTZdjO6BAwR0DPu+HaFlr2p/Edvz59mB9eaFmRQeENRve8Ot2yQ29ncbXcpAvHu7
	GPQzGEmlx8ZanWGwx4tJeMQ1hn2gg8SlRcj/qsFbyOUHDUlqGpP8/SShgHrPQoAWrRj33EoyluS
	SO73DJvlfVoIEcuE1KmKXsh6rt82DO71FFJ1imyIgpcuBjYirAf3E9dxFm0bSksYNWrtuKWW6QJ
	h9a6SfkGzlUuQi3IbJ821B9H26WBs6RHQIYhy/z5STV3lNGw4s309ys1zU8BSy8Ebsd674GpchB
	YuJ/xmBJGZuD1xBCnezDQi3o8dnZ4dUStl8O8PYe0OF0zZo1gGAiGXpwXaU5Nc8fbAyNGIs24jK
	gRco3ki+1NSDUEveUBH12Kg0f2e9UuoeihozVMqJVi8ImNJcmzWkyS0+tjb7hZkcgUotyswarrl
	khLMbs1alvUoytnLrHrBIGNp3lXVGzan1fGsPRDR2vxHsoCcJIVk3TRQovr/pc8QxITOANrN+P4
	Lh53BPNVkOqfoOKcjOu3LKIByXarWUBj9PrSFZyIDqrzU5Dsvx27BoHp8rCa95MagMsbNOPSM/0
	t/Yc+SM7FzThARQ6e/3HcURtVR+CIJC6vHPajSJ9YsOiGZBbycHdnzzlEVs7QAepBrWgpAWKaAV
	wQA==
X-Received: by 2002:a05:600d:82e6:b0:4bd:c422:c8aa with SMTP id 5b1f17b1804b1-4bdcf8bea79mr313029255e9.31.1798516408311;
        Mon, 28 Dec 2026 19:53:28 -0800 (PST)
Received: from [192.168.0.2] ([212.50.121.5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad3e6esm554655275e9.2.2026.12.28.19.53.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 19:53:27 -0800 (PST)
Message-ID: <f5c5fee3-d3ce-4821-9394-8a2634a559e0@gmail.com>
Date: Tue, 29 Dec 2026 05:53:44 +0200
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 26/33] MIPS: ath25: mark the AHB error interrupts
 IRQF_NO_THREAD
To: =?UTF-8?Q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>, James Clark
 <james.clark@linaro.org>, Florian Fainelli <florian.fainelli@broadcom.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, John Crispin <john@phrozen.org>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>, Huacai Chen <chenhuacai@kernel.org>,
 Paolo Bonzini <pbonzini@redhat.com>, Paul Cercueil <paul@crapouillou.net>,
 Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
 Linus Walleij <linusw@kernel.org>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, linux-perf-users@vger.kernel.org,
 linux-gpio@vger.kernel.org, kvm@vger.kernel.org,
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
 Gregory CLEMENT <gregory.clement@bootlin.com>,
 =?UTF-8?Q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>,
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 stable+noautosel@kernel.org, Sashiko <sashiko-bot@kernel.org>
References: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com>
 <20261224-rt-mips-preempt-rt-v2-26-be8ce9341ef3@bootlin.com>
Content-Language: en-US
From: Sergey Ryazanov <ryazanov.s.a@gmail.com>
In-Reply-To: <20261224-rt-mips-preempt-rt-v2-26-be8ce9341ef3@bootlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/24/26 20:45, Théo Lebrun wrote:
> The AR2315 and AR5312 AHB error interrupts are requested from
> arch_init_irq(), before kthreadd exists. With forced irq threading,
> creating their irq threads dereferences a NULL kthreadd_task.
> 
> Request them with IRQF_NO_THREAD. Handlers only access registers, print
> and restart the machine.
> 
> Fixes: 1753e74ed8fa ("MIPS: ath25: add interrupts handling routines")
> Cc: <stable+noautosel@kernel.org> # MIPS doesn't support PREEMPT_RT yet
> Cc: Sergey Ryazanov <ryazanov.s.a@gmail.com>
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/all/sashiko-outbox-281700@kernel.org/
> Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>

Yep. After receiving the AHB error a system is effectively dead and 
there is no more scheduling delay problem.

Reviewed-by: Sergey Ryazanov <ryazanov.s.a@gmail.com>

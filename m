Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797273680;
	b=nv/TXoeXOvORBVRnYFPQUVKUjNQ0nRXd8zU9pu5WGx+XG2SyQE0958InGHxtHeEh18CZ
	 IXR3ziDpObpQ9RdYzcJE29TUUfXwLMTAO7U0lwXns3cqJubZmcEXrdP31SXANXpRVBU1X
	 HGNQVYgfCFaM3hJodWSS/nVpDA3K2qLRDym4OKgQIhE9JfmoSKDzOT2AvWJECFNlhIk0D
	 IX+Jri3YYlw+WGUuzy2vbjPsiyUEmVcVCQNSITJEeJ2q72taS0jhT9BxBU+E56jwip5lS
	 9/TRhlcrvfI5JEnKdx+RwlVIkSde4x+ybQtdEAjliBtirjYi4U2+Wjh4Ns/FrkyP29Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Lw6RehhNR1bNS/NZR8mux11EWMCluCEoks61ay2pex4=;
	b=JS7wdrAF/BoO0YVX6OszSctXB1kziKtR2F6sucB8Xlk31LlbGZOcg5SsQco4NuIEZ0mB
	 DW54hZdWR6HC2bZF9FozqW+3/5Wlw4SLFGMWmRBs0/xz93WXaRPpc0wJ+WKMI6ETiF3OJ
	 TzB6bL2O3fwh2AeeGDMvCDIAqd1pUZ//eN+9gEKeSDVC7UhdaRqTSlonWJXthYAk+1uHf
	 6XEN/ThariKcON4wENMvJkuZbW8PrdbaxwrQIAwBt0BkTHsrLa0c0eFH/BdNd3M9zHdlz
	 5M2F4FwW06UbT1qpSK7n8BNs/n7leDOlGxecPIpffPhNYeacpFPfXH8XYt88fASg0pg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Dwss/iiY";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 897A5606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 18:41:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 897A5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dwss/iiY
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3afdc36f3abso33588871fa.0
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 10:41:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797273679; cv=none;
        d=google.com; s=arc-20260327;
        b=rWdMWCD5M0VcVKjg65/YRJb6/KiEJc9ZfwIXqoHijvMJ6TS76wdOvurVWNshsqGcEP
         rK70YsIsmRH/dwi0iqRwE6eqFaI3v7uEg1eei3ckNi5O96ajfw+EbL8x3JQdDllZNL6b
         nO0sIqKhxj+88O4fo3wmD1H+zmWDXXuTgeobOfjIPyiuJ9b5neH1+VG63RL5i7jgNgyl
         DcFv9KO9px5r/VSlBJilOgi43wdKF4Sf5bngzT15J68myVsDVCaZItJE4HRFfSmdKz+5
         P4vicJiT0xCchakq6L8wVRhzMWuKgaZurJHvTbUHHzeK6aA26Y1ORsD0GRcQycOP3/NH
         Ws7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Lw6RehhNR1bNS/NZR8mux11EWMCluCEoks61ay2pex4=;
        fh=iWYJGclCoTNtik4ys9IBsF88qGvFIUCDQhIA8c2ArSs=;
        b=hEeNxrOcYI9f9q+OHLewIUU6CGptFbJyDs+URz2HzmPJ0/GMqxWZVLaIr54HDycjBp
         2SBpwQR64HDnyOHGe821/XGN+xeCQSUyMHsRKtr0I1zPs2c5r5X42b9/mUV/xGFVAKV5
         f0I5q8yb4E98q5q7OTSX5oR+c9B47SXmlyYOrvkL7uTP7CbA7fXGs5x6uEGrAzYCzkCx
         25TE6ENct+mBBbURpGtn56X1f5sZFo9qVFEv/IHtPjsFiAdfr7pHWy1NC+HdhJtVL/MQ
         SQZt+iLpqx+12vbjI3TzCigpq1d5MHcX8DcCjfY2i1QEyWFEaO0o7r8NWZaH5gD4Hv05
         Vz8w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797273679; x=1797878479; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Lw6RehhNR1bNS/NZR8mux11EWMCluCEoks61ay2pex4=;
        b=Dwss/iiY7HOlIozB8EX/s/EE1mo4zeoM8niBC+q4kA20CpQVO/c4fs25nLAyPq4HhE
         J16RrrpY3YLOLfVxnZbsxI7za9YmwmcCQoT+5KlbdJMTqlodj12zmSGewCPIRSVJDX/u
         pswCMJWUzBl3jCa5VgCigAtdROUL2N4400BwXOzsKSBj6ME2phNQJ+4Z+AsX/FljAHH5
         5RAZ7j0+uxAsJb+wi8lmBuRoxg4dLEwbo/3VA2aMA//m9QuSoo1z3CiO7EL04/QHWj2U
         ESTxJKfYxOhMVFH+/92UkoYCZ0pBmCluXXtKi0zcY//TL6GQ19zQvnNZa7PuB/ZTWnCZ
         7q+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273679; x=1797878479;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lw6RehhNR1bNS/NZR8mux11EWMCluCEoks61ay2pex4=;
        b=PXDi8HYz4M/aQMFrvlgf1e6Z3r1g1yRASACYDkpwlgENpgtgcVNTZxtKBjpR0Fbssb
         mzPOOGdLMSgJH7Siku6V5LnIX1Z0vhvJMs9S6hCVSmH2uBIPZ8q2PzJLlKsYB/LwJ+Ry
         5QyyViByPaeXcwlQ3jq428RWp/n8FOdJrs7daYoGHDFVUy+5z8e7Y0NULb0qeSB7xSBJ
         mpaXAIXcmlu/w6hqv5t9gxPUVfX8532wR7DvzEfGEOsZ0r7lWguMKO6kzxt9uoPCeB/x
         h9jKGqoFbhiMoBcxbWxDjjegaVIgUb1VctNy+obqyY9LDS/Wk1xTE0HfVz38WbNGD+GT
         EZNQ==
X-Forwarded-Encrypted: i=1; AL+hErGR6U0CpMoVLqIYbOJyirIyOKdTSV0u0WDuNEJ1mCvUXiL12ckvZIstyazzZc6h301Y1dizvZHFCGbc6FtuLl14@vger.kernel.org
X-Gm-Message-State: AB4q+uGDWBkJUTRFJKSLrbWUu7ONfFSBrSiNSA3+mLyh3T3U/kWbIVR0
	ZlQaZmA3AaUN2To30mXTbJmpI9o8pE4urKwOcw73UkS3KFiQP0kWIPfkgSGeMn1H1dQxmQCJe3x
	9oi/NfCOMlEpiNPG0pFzhbNLQ4ZX1Qd8=
X-Gm-Gg: AZFdTZe4gxNHRpr9fHVzLYh6silsE4zecUVu7xjYj7yw7JuWUrBktT1g8RqT+S+hm/J
	K9XcofUwdn7113st4UaZBrf9ExCKN+PNPKeMcrIs/wlaEFxtiNaDtLrC4x4sLsP5hYIMV3Ss7m4
	L4jVCsAwvT85U9t+Y8KpPkCMe3GNoiaKGj7QbRpsllsZ0fLgtH8IXUcO5kg4mMedI0lFf+uER6Y
	OacHwS5y8mMKwXa17//3Y2Be6zLpQ18rFtN5e7mh+IWuzZaxUltkFoOWu7Wiz7VQpIyV8Pu4DLR
	MpTF6ZES2WleHzXWTEdBrQ19nkHkKQ7JSF7SSzofBUMWt79MmFypyDSLIWiY8vgCrhfSiwpDOXk
	7RYrFODElSunLQ3bHUIDnXH1DDH/yYfWKevP7dnSIoety+lLveEp9PDMxvakBR9vkRJNqv799DU
	P8qWbwg2mOL90W2Do+CXBMO1TxtDgXLEOeS0dDRuh+zO6Isvx7OENpcPJ+Z3YKmC1rUFXYuUMQ/
	bgh7T7fLSKe
X-Received: by 2002:a05:6512:6c3:b0:5bf:d2c5:a585 with SMTP id
 2adb3069b0e04-5c5189e7a06mr1968297e87.66.1797273678500; Mon, 14 Dec 2026
 10:41:18 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261016-alpha-perf-tools-regs-v2-1-406c9628320a@gmail.com>
In-Reply-To: <20261016-alpha-perf-tools-regs-v2-1-406c9628320a@gmail.com>
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 14 Dec 2026 13:41:06 -0500
X-Gm-Features: Aa3M54r4BFFJRdnvjI9WdeiLKlnTz8x6DN_ORBteKkxC_Z4yK5h1YPOrdLW17_w
Message-ID: <CAEdQ38FE-+FPt1xW_eStpiQT+W0f89Hzp7G7oSSyo+1HqaFtWw@mail.gmail.com>
Subject: Re: [PATCH v2] perf regs: Add alpha support
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: linux-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	Magnus Lindholm <linmag7@gmail.com>, Richard Henderson <richard.henderson@linaro.org>, 
	linux-alpha@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Oct 16, 2026 at 10:02=E2=80=AFPM Matt Turner <mattst88@gmail.com> w=
rote:
>
> Add the alpha perf register tables so that -I/--user-regs and
> --call-graph dwarf work.
>
> r9-r15 cannot be sampled and are left out of the mask. Perf register
> numbers 0-30 are the DWARF numbers. The pc is DWARF 64, the column GCC
> uses as the alternate return address column on alpha, so libdw's
> frame_nregs is 65.
>
> Assisted-by: Claude:claude-opus-5-5
> Tested-by: Magnus Lindholm <linmag7@gmail.com>
> Reviewed-by: Ian Rogers <irogers@google.com>
> Signed-off-by: Matt Turner <mattst88@gmail.com>
> ---
> This depends on the kernel side, "alpha: add HAVE_PERF_REGS and
> HAVE_PERF_USER_STACK_DUMP support", posted as part of:
>
> https://lore.kernel.org/r/20261016-alpha-perf-regs-v3-v2-0-17654742226a@g=
mail.com
>
> --call-graph dwarf also needs libdw alpha unwinding support (abi_cfi
> and frame_nregs), which I sent to elfutils-devel:
>
> https://inbox.sourceware.org/elfutils-devel/20261012-alpha-v1-0-46760216d=
fb7@gmail.com/
>
> Without it, libdw rejects the thread and perf reports the error;
> -I/--user-regs work regardless.
> ---
> Changes in v2:
> - No code changes.
> - Fix the link to the kernel series, now pointing at its v2 (Ian).
> - Link the elfutils posting.
> - Collect trailers.
> - Link to v1: https://lore.kernel.org/r/20261011-alpha-perf-tools-regs-v1=
-1-2a5940e22548@gmail.com
> ---

Arnaldo, Namhyung: do you want to take this through the perf tools
tree? Or should we take it through the Alpha tree? I would like to
make sure it's in v7.5.

Thanks,
Matt

Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796671596;
	b=L8Gw+76/AMTgQVgmsJXD+5Sl4JaECC/g3YTKI5N4vZWbks1bCfvErr6gcpeJ5BeFgTrW
	 FygnlFscYjJF7m11TOFnTM+gIuRvMO5FaP6Zw0hBOhKV9M4WsQBRrd9YRISOOtLGNQ3H+
	 F/IiZmiOOW1O2F1UyZUq4lLg2miUqlzESQkSn/hHBLGlR0JKgMZRbDEDf6nr2PicSPZwI
	 ZwPpVgSE9Rox4N0aS3vVGxPTnGTKy45CzUGdR/S0Zxwf8GnXBj5fUZL+JUPjN9KFEgFNz
	 goOfP34HAaVzG9Lbj2YSe0Af++tKAr4paBz5JaKRI20+Wz7kS37pamAiE1hTTL3TQGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=L6SwYpRIZoU5SdYmm+BDQLS4aobVIC/VUva1hEF2AkU=;
	b=4R+uU8LPyu56Onc7GPe8TQyYaFcu6344dTG62Oxq4n+dT7l9lrm8wBEWk0aNkI1jOTVl
	 wJsEfKQRnPYaiU/EpWKaL6/7tBCyfs2TThX59SCnz5Q0KDivbtZ+Mft7phK7ZzJe3gsFA
	 fEJS3ZyuMVYGxntHlGMo8wKkU3/SoJPrIriBJfI92XpSWVnX8nB1C0itWmK6zZS6VDPgb
	 9oSCbB6UB/RCJke5tM9DZmQOlsU2yiVRfYXiCv2e8RD7+ScIDJYDWO/0U/ArCoUSRvdht
	 Qrw803Tf567eBKNUyg92s9ehKrvYHFuB0Xj/eXjWqavz+VnG3zdwa4CTSxT3FCDnVjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gYKOpguT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21A93606A339
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 19:26:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21A93606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gYKOpguT
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55df91cf1e0so35951cf.0
        for <linux-perf-users@vger.kernel.org>; Mon, 07 Dec 2026 11:26:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671595; cv=none;
        d=google.com; s=arc-20260327;
        b=eVxnlEolcySliA/3FkN/zWOqvhEVNMH/rI+yWPejp49kFAK9sjLaM0iGUAST7Dndq4
         pfNBB8DU7ZbxFTgFmGtGtTfjSN772zWWSaMnZEbwBEHcDr955J+Q5UsuCZUjD6iQ/Evz
         LPOr9os+OZ70labNzj/c0b2RII1AgRi+dQWhR3J6owuLEHQze7uKUzEQN2ONkUUPRpQC
         UKUzllpE390f8wjIEWU1j7PrYCzpev7008df81hxRCJSCCZmma4hExt5uwqd6v+NYyPI
         lqiorHAnaQO/2NMtVTzVhg12gkwUGdu10dYDJAXOd/NBPd1JsM0XxoDreBPJxohdwq/N
         oSSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=L6SwYpRIZoU5SdYmm+BDQLS4aobVIC/VUva1hEF2AkU=;
        fh=n2+0xrPpXpXrS9JE/hbiHDQeVfOG0Cukuxn78MjxxRI=;
        b=b9KdeVjwl1qgB5imz26mSFkt0PDb/EflR5/VzRDs361yLoZN/Qk0s4tQk4NeHp2ZUW
         sTGhEIQWXejdSb7mJP9cfHHRQD4Qczg+ZEKBO2XcusjXfcv+LkiVG9QntyfMOOTft0nJ
         MkeY+2TBTncoYBQL1pLJp70s9pJmG1b7V8N+B8stnxnIk0GKciWGHuMTsEHVhMTTWmjQ
         RfT6zUm9ifMRnWjov23tpmgoJC8ogPtxRdnMvcm6EEN7gQeMH+yyKgTx4xfLG9BOih8r
         l2fzYqMLh9oesmsQJBGyVPtQ5R+JJ6ATjq6B0/w04zOTQ157NCUMMFNXbrpERWeIyIR5
         z4Lg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796671595; x=1797276395; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L6SwYpRIZoU5SdYmm+BDQLS4aobVIC/VUva1hEF2AkU=;
        b=gYKOpguTZhpHlnzp51/DKhMC/mihc0elfdG1D4oIeoQdRxDoVIOrAEI9+bLCmIgAWS
         dhLGpxmO5eyP0BObYfNYCqnqevIlupl9m+1Equ1c470tV2AD5HoF1Aqz6Ts/EM06kIk9
         tBQA2KcLgfh2Yro9Z5jBtfCs/D3WUDZq48RAObDbwwIROabxBxqyeyxZ0z3zf+RXIYZ/
         QixdygSorqHvoa5tLwx5M7AScfxJcWegcb24aZdftxWBcHjvn5+0mtNOe/wccSRKMZBN
         ZQG4FOhikZgYikTsLJvulUaw66DF8+7v6OzrhkyGsu9JBAZNuPV4k7iSQ9a0YSizlo0B
         ULag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671595; x=1797276395;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=L6SwYpRIZoU5SdYmm+BDQLS4aobVIC/VUva1hEF2AkU=;
        b=MH3utKkR5yBruIjeHz4XT8hv7mLinIlnOPGY/G0StFktLo8PJGZaV+TEiCqAPJmEhp
         SbCdOmGbhBYEQnXURd7L/03QxnZWLiSAhjwPfpa2PK0kBTlbUQdMulDazO/uoYj5e3Cf
         i7hvJZSEOmPxZmUfw8lgspPKNDIRJu0y92E4qMN/XCCoXK0gDOTIc8q/drMtvvxMTuqa
         t+csFReEI2sri35d/sNXqeS6Yu9Q2mi89b2HaMnlawmMZR4sxMM1afjHvkJQ66P9s1lc
         AidQlEcIpP1fJnyrvzO4tkSkYCsNq6dVknJSaz8se4YrEnblR93Acb1U5lkPniZKaXEu
         PCOg==
X-Forwarded-Encrypted: i=1; AL+hErHi7wcvY7IdJxzgLIMnSe/8pvUPRIZKUIAKnvK6hNP2zXcUQbfxzQV4bg5KsoBfcvobOpEe1XaAZPcVmYpp5S3X@vger.kernel.org
X-Gm-Message-State: APuU4Z9yoEI4GNAiXCF+qpcXRhG5nJOw+Fm0sv2E+Y+/rdSLh0sUdZGw
	IiwLov2jE4W+qwn54o2Wkxhgu3hxuwsTpA17rCOAyiXuqsWXeWvGnwbcX3Mq5p9X52LdjBGpCE7
	3id2tka9z/Ng1YfL6u53gEwz1Vur9fTUrgxSznWVw
X-Gm-Gg: AZFdTZfJfZR2xs1dh+V3+J2oyNB/K5ObLI5TJ1h5cvujYh1DF8ZjVgJFABigiVs3woK
	7fQvJSAWAFrkNsLb3Urg0VsN6hlAB6TnKsv83d12+CihMi12UMWsV+HoHxlDfmTR3Isi0Fc+vCK
	stl7ecX494SBJAQKVmAJFiYo4lk8vt0alxb7kZiHS6RfHn3rF6KHHJXAD22Ap5EOkL6srNQ2qIN
	p5I92IxRM+7dQpzRsAhfmwPijfKpV8DB+b5NspEFZ181pkut4K3z256KhLRHqJ/At2wK7J0W0zR
	KWOOC0HBwa5AhKq1fVoqFK7/v9pxIIGfER9xcczvsjcOg5TYXwH8y7av7vuE5ljgrdyFfRihbCZ
	hBIyIBnPmsPpr9qN1ajgdxrH32N8govO2O/nNbiiZ56RMaWDD5V/0KQATi3i739ZxXhI=
X-Received: by 2002:a05:622a:5e19:b0:536:97c0:dcd0 with SMTP id
 d75a77b69052e-55e6838c429mr1240021cf.4.1796671594322; Mon, 07 Dec 2026
 11:26:34 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125061523.1540234-1-irogers@google.com> <20261125061523.1540234-2-irogers@google.com>
 <a98fab70-48fa-4640-88d2-a7a08f523128@linux.ibm.com>
In-Reply-To: <a98fab70-48fa-4640-88d2-a7a08f523128@linux.ibm.com>
From: Ian Rogers <irogers@google.com>
Date: Mon, 7 Dec 2026 11:26:21 -0800
X-Gm-Features: Aa3M54pdSn1ACXqhMPZocD5LYCVsCwdKA7URQeB_jiDwlVn9sm56fs8g-vdaeU4
Message-ID: <CAP-5=fWx_4cfutuGh9Ld0Ysz4DOjL24YG7Z7HAbcuWf1F6vF5Q@mail.gmail.com>
Subject: Re: [RFC PATCH v2 01/30] unwind: Add Minimal DWARF CFI bytecode interpreter
To: Jens Remus <jremus@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, jpoimboe@kernel.org, rostedt@goodmis.org, 
	peterz@infradead.org, mingo@redhat.com, tglx@kernel.org, bp@alien8.de, 
	dave.hansen@linux.intel.com, x86@kernel.org, catalin.marinas@arm.com, 
	will@kernel.org, mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, 
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, acme@kernel.org, namhyung@kernel.org, 
	linux-perf-users@vger.kernel.org, mhiramat@kernel.org, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, bpf@vger.kernel.org, 
	nathan@kernel.org, llvm@lists.linux.dev, nsc@kernel.org, 
	linux-kbuild@vger.kernel.org, ojeda@kernel.org, 
	rust-for-linux@vger.kernel.org, ardb@kernel.org, linux-efi@vger.kernel.org, 
	maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org, indu.bhagat@oracle.com, wnliu@google.com, 
	dylanbhatch@google.com
Content-Type: text/plain; charset="UTF-8"

On Fri, Nov 27, 2026 at 7:37 AM Jens Remus <jremus@linux.ibm.com> wrote:
>
> Hello Ian,
>
> great work, I like it!  I am working on adding s390 support on top of
> your series.  Some early feedback.

Hi Jens,

Thanks very much for reviewing and working on s390 support! I've
incorporated all of these suggestions directly into RFC v3 so s390 can
layer cleanly on top:

> For s390 support I plan to add the following:
>
> For the implicit DW_CFA_val_offset(SP, -160) rule, as the CFA is defined
> as SP at call site + 160:
>
>  * @DWARF_CFI_RULE_VAL_OFFSET: Value is CFA + off; only used for SP.
>
> For DW_CFA_register (mostly used in lead functions to save FP and RA as
> well as SP):
>
>  * @DWARF_CFI_RULE_REG[ISTER]: Saved in another register.

Done in v3: added DWARF_CFI_RULE_VAL_OFFSET and DWARF_CFI_RULE_REGISTER
to enum dwarf_cfi_rule, implemented DW_CFA_val_offset /
DW_CFA_val_offset_sf (for sp_reg) and DW_CFA_register (for sp/fp/ra) in
kernel/unwind/dwarf_cfi.c, and added KUnit coverage for s390-style
sp_off = -160, DW_CFA_val_offset, and DW_CFA_register.

> For s390 support I plan to add:
>
>  * @sp_off: Initial SP offset from the CFA unless a CIE instruction says
>  *          otherwise, caller SP = CFA + @sp_off.
>  *          0 on most ABIs; -160 on s390, where CFA = caller SP + 160.
>
> That would be used in dwarf_cfi_parse_cie() to initialize the SP rule
> and offset.

Added s32 sp_off to struct dwarf_cfi_arch and initialized SP to
DWARF_CFI_RULE_VAL_OFFSET with arch->sp_off in dwarf_cfi_parse_cie()
when arch->sp_off != 0.

> > + * @cfa_off: Byte offset added to the CFA base register before or as the CFA.
>
> As a non-native speaker I have a hard time to understand that comment.
> Wouldn't the following suffice?
>
>  * @cfa_off: Byte offset added to the CFA base register.

Agreed, simplified to that exact wording.

> > + * @cfa_base: CFA computation mode (&enum dwarf_cfi_base).
>
> What about renaming to cfa_rule?  That would nicely align with the
> {sp|fp|ra}_rule and *_reg.

Renamed enum dwarf_cfi_base -> enum dwarf_cfi_cfa_rule and cfa_base ->
cfa_rule throughout, and added sp_reg / fp_reg / ra_reg fields to
struct dwarf_cfi_row.

Also note that following Peter's feedback on x86-64 kernel unwinding,
RFC v3 is narrowed to the user-space unwind_user series (8 patches),
with the standalone verifier split into a separate companion series.

Thanks again,
Ian

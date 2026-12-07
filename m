Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796671706;
	b=BeknhnY2PH2MO2psIhszWDgeBk1X8Xno/mF9KpK/WUy2c+V/vL18PjTVi7K0iL/fu6ma
	 AunOd0yzjk6bj2JbI1dZ/X6OrsrgQU5Hg7+XQ5uy32kGizsJg5RdrTUfDos/zVMAGwJlc
	 LZtb/HcHn9p5ymgDHUKF+i9JF0orzoI4tbl8xF6L0WSBDiEPyozau+gd1ncPgHzdWjWIU
	 u2qpTZRmODK1Ms/vyN+mxHfj/kd70NGzvXXpBtvBnHjolZs+nWEyjkzaTFQidNOoUjrW4
	 g6egT3HkZLGh9doeLxBCG2USwai+JMqNVdQ0sdM0DjH4zloaC1+Q2le+UmZS9rE2Swg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671706;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=reCm4BbcpAsjjVgBUeiHAdk1tj3+cnkp0I9XXhwRcgk=;
	b=ORLH294N9Od6qrZeQ4Rj3xeyN6nc5Inx2/FTpIsN4L7urY9yRAfSSsUzf0THo3CLs8CW
	 seXD52rePfPU1HKJ6RtILmWaG1vQtbclGtDmkE/+8O9aGz3CN4/qSHFHz2BkYNTmZ7orY
	 EDeYAzoXDVx+t2C4CNCrvTUJKisPQm38i+Od/WXroG30kCwqok93qF8O2iesBU3AsbNsq
	 MEokUGu1rJTyVKyhl4vhjs1HNZD7QlTPaOYiJSG+84ac+3+LUX/Mh3LKXBf91KigB4h+J
	 J6OqDGUVi6bJ30CDl3ZC1bwn+1d4gUK3iQkDTZi/GEVCrTPu7oL3rH9T2EsgOOIcnhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="m5vdB/BS";
	arc=fail smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49455606A32D
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 19:28:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49455606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=m5vdB/BS
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-54492d8a988so40511cf.0
        for <linux-perf-users@vger.kernel.org>; Mon, 07 Dec 2026 11:28:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671705; cv=none;
        d=google.com; s=arc-20260327;
        b=Hzz24BFXNg3/k0ng0n0AKj5Prnhz5CAN3qocTedPVq7QoMpJK5Tpe10YyIp8U9V/v+
         /rwwZQgfR5i/Ka9X8nG5B0W2Yr220FNb/WgQWSRvW6LYPz/oBOwS77ACchvXzz+nkgrF
         FsVT1bEsqy9Dpx4K5ucu+xHdOo56aD2O/bcHTW7i3GmRazGJCjkHghZ6/TzdXvO5fNP/
         ltN7mIVD+4S6B8vw6ddlYZ2Ydwwwv1t9Oz8rUYIKzrV4vvsZIjo5vYyBCJFS7pC8T4o6
         L3HApCHIjqD0/+uhzxQZ/N3wFl11DxiiHFmMdfCQTNcODRfmxqiVQ8vCcMWHng6SmIzr
         WZEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=reCm4BbcpAsjjVgBUeiHAdk1tj3+cnkp0I9XXhwRcgk=;
        fh=48yDHeCDHIZLYwlVqxYBRtS8WLrUhZRuhJEPVmsLeus=;
        b=ZsVaZOhm+tXwDMkA/j/9RTlBgForAJvVxJt+L9q4Q8FehChFO4Bg4CtVUDpkzyMOFt
         6nc4q8XZf5y0VnkIy1u+dL7cxc238wdpAfMSSKb94qkIRe071Pag2gdIMQ4ZeYI7IUqO
         yP+jtj76L3PfxLTbJx/H8COvXpYdlXiaLRlJmvBOV32XnRyLSK9svz5xcpQVHwQug/0I
         kW6La4wGzblx7RJiXlKc05t48dUk4vQXL/oDjHU/rgoO3Wn+TrjLpNwkEM5hPbrXSbBk
         FmM3GrdT5q1pT7lvry1dAOq1ayY33kVMBVwXgO1sp6H0s+OI+hiikvCNG3fE5RrSXIRe
         YT9A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796671705; x=1797276505; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=reCm4BbcpAsjjVgBUeiHAdk1tj3+cnkp0I9XXhwRcgk=;
        b=m5vdB/BS2S/K0FWEK+PxIOfllhFDHrgJ+uPQ/kzOUB499QZXzFfm2dlHfRTOto9JP0
         f4KWTZn5eo+4saogjBkBDrBB+39pQ/KX4wfUUp0d537yXQVgCQDtyiJ02BLUR9dhYGTI
         Yn8CNZ7Ye7oTTRxS6Ppz6cfSRWJgqZ9PIq8oTGtL/qtfqFLAapIeVeH0qJ+6Pw/j6PC6
         jYbxHOrKgMfXY6NJsqS9zLi/jzVzMvFnypvlt2W+4fxIYVSIAYWghS39ZjJpUrP0Pzii
         sSAfHw9NsYOIFvuBjJ6KQm6ACjeXdLed2QYqbOEEy1JNYi+Lqusb/hp/BVkdgK8tPtZD
         pJ4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671705; x=1797276505;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=reCm4BbcpAsjjVgBUeiHAdk1tj3+cnkp0I9XXhwRcgk=;
        b=cx5CCfp7kM9RBWcT7B/q/6f6wNKvfHUf0Wq+QzRWBHNG+VyRPnoTFledA1X2IUra0z
         KKaEsR1iJvqRofqT5S2egnDgbult15I3dYXpbYME7etCRcOtHBSvHJMVabDYED4W78c/
         PDCH+mm5qQImkSA+CoZ4z8mY56zqMxIrjjOeTM3PFbrjhliUkNLYMDfR7788dqCtT57c
         lYUxxx2tlgqFN9T38jq8UWViIkUtkNgr2/anQHYozuZDnlytYIxec95AoRPRl9f+Swf4
         hW2XpIKD5vux8C5K6jMSuVJ+y4ZTQqwGvnR4ugcDTERdi1YspbQnLgEwV1p65jnY7e/8
         fLBg==
X-Forwarded-Encrypted: i=1; AL+hErETQGNoWHTcbC2NeOFxfM8rRCO6w7EYRb/l4SzLCZm3WD+wAuXM9VhuRbpniO+f1itAWDQXWefhKsDWY0PBPU9r@vger.kernel.org
X-Gm-Message-State: APuU4Z9XkoPfHuJTX+wNwb2jHSwjCQO+mKX/bpvb1kfI471W7KGGeYBp
	Mcg/YD71lrhzx+/vDtUZNXT6LTgQSnJpB6YiSA/uI1y/bRPMStGaVWSHVvRlxugVNUKngdkQwPk
	9zZb0jAJcjLsLH0RpUbfUkKyg+ssHfYhqppjIKa5k5aX8NVrtGxSBHBggbJ0=
X-Gm-Gg: AZFdTZeieR/w8ebPv9iuvrjqrhVPOjkpFZpmoUAX9YibT7cBLGhZKaTYRD1ufX9bHGf
	CKBTn9l9GgvoUBdbJlFaWCOwcaUFp+KvdNlEAYvMqqkv7La64aXqaV4JCD5/dqSLnJc5tTd9FjW
	zkw26SyGlZ6scpEXxTCVB+2HCNCrD0eI0vgqtUEHogowafC7jznFncOmGgKlAS/eGL8q211mZP9
	yIjPX9PkEL7WNbNIFScVana7WQhZyt1r/kkvsGlCqMX68E3rCJkgkKi0NcSx/gVUy8t3yf6OOgP
	MGeZNDk8eRNup2IOcGoaEep4AfPHpqW5cssnNYnBrZJCGrOSmE5Yn4jYx79E4MYOZiU30vc+bqQ
	1srxWXR8Yewg5xY0kZ9zeAGyT6fyQyxSeGvhCdlH7QsRRTqPPU3+tjhAwjh59W8mM21c=
X-Received: by 2002:a05:622a:2296:b0:55e:36d6:d6b9 with SMTP id
 d75a77b69052e-55e68483cd7mr1143231cf.19.1796671704616; Mon, 07 Dec 2026
 11:28:24 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125061523.1540234-1-irogers@google.com> <20261125061523.1540234-4-irogers@google.com>
 <b3e99b3a-7dd6-4e3a-97a8-3011a5f52569@linux.ibm.com>
In-Reply-To: <b3e99b3a-7dd6-4e3a-97a8-3011a5f52569@linux.ibm.com>
From: Ian Rogers <irogers@google.com>
Date: Mon, 7 Dec 2026 11:28:13 -0800
X-Gm-Features: Aa3M54qddSI3Xt718PDgz5ff_qhDTmeIoBJFm-jUIim0sqbhphadTqwTe37zHEo
Message-ID: <CAP-5=fW=j3dchKMc3bC80FzKseLsLsTWKVJNXP3WkeXHdySyKg@mail.gmail.com>
Subject: Re: [RFC PATCH v2 03/30] unwind_user: Support Minimal DWARF CFI
 user-space unwinding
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

On Fri, Nov 27, 2026 at 7:45 AM Jens Remus <jremus@linux.ibm.com> wrote:
>
> > + * @use_fp: True if the CFA base register is FP rather than SP.
> > + * @cfa_indirect: True if the computed CFA address must be dereferenced once in
> > + *                user memory (DRAP or signal trampoline frame).
> > + * @sp_from_cfa: True if saved SP is located at *(cfa + @sp_off) (e.g. vdso32
> > + *               sigreturn frame where CFA points at sigcontext).
> > + * @fp_from_fp: True if saved FP is located at *(state->fp + @fp_off).
> > + * @fp_from_sp: True if saved FP is located at *(old_sp + @fp_off).
> > + * @ra_from_sp: True if saved RA is located at *(old_sp + @ra_off).
> > + * @ra_from_reg: True if RA is still in @state->ra rather than on the stack.
>
> This flag soup is confusing.  For s390 support I would need to add the
> following to support DW_CFA_register, which would make it even worse:
>
>  * @sp_reg: DWARF register number containing the saved SP when if @sp_from_reg
>             is true.
>  * @fp_reg: DWARF register number containing the saved FP when if @fp_from_reg
>             is true.
>  * @ra_reg: DWARF register number containing the saved RA when if @ra_from_reg
>             is true.
>  * @sp_from_reg: True if saved SP is located in @sp_reg.
>  * @fp_from_reg: True if saved FP is located in @fp_reg.
>  * @ra_from_reg: True if saved RA is located in @ra_reg.
>
> Wouldn't it be preferable to use something more similar to struct
> dwarf_cfi_row?
>
>   cfa_rule: UNDEFINED, SP, FP, SP_INDIRECT, FP_INDIRECT, REGISTER
>   cfa_reg
>   cfa_off
>
>   {sp|fp|ra}_rule: SAME, OFFSET, SP_OFFSET, FP_OFFSET, VAL_OFFSET,
>                    REGISTER, UNDEFINED
>   {sp|fp|ra}_reg
>   {sp|fp|ra}_off

Completely agreed -- replacing the boolean flags with explicit rule
enums made both struct unwind_user_frame and kernel/unwind/user.c much
cleaner and easier to follow.

In RFC v3, struct unwind_user_frame now uses enum unwind_user_cfa_rule
(UNDEFINED, SP, FP, SP_INDIRECT, FP_INDIRECT, REGISTER) and enum
unwind_user_reg_rule (SAME, OFFSET, SP_OFFSET, FP_OFFSET, VAL_OFFSET,
REGISTER, UNDEFINED) with {cfa,sp,fp,ra}_reg and {cfa,sp,fp,ra}_off,
directly mirroring struct dwarf_cfi_row. I also updated the
ARCH_INIT_USER_FP_FRAME() definitions across x86, arm64, and riscv, and
updated the @cfa_off kernel-doc comment as you suggested.

Thanks,
Ian

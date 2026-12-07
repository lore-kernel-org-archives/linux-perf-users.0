Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796671871;
	b=Sf8bh6N1VuXNyCiwosPPhCvfiqcZP5Z6f/UeMTxi5Ru1V5RuwIh7dZyv5LCCTkjLYzny
	 Hw6tTN8SuZWm8qwlS/Y1gZjbYXk+WWwzR+ImyPngnvP8Ge23N99/FvucSTmcvEqTWZhGq
	 d87gJI9wd10rDAWA1ZWCvwDbHv1vewjSXHT6G6cCqMyHCLP58sMQlj4HHgXHTADEC/kCS
	 2UucyBuQE0PCm9H4WUDwlVLyGTxC/on1G9PPR2G95352tmZQIHiIKeFdkwT6f+FGt+eTW
	 /yxYm7GN3jClQCc5CkpE+ZVJkctIfqyVRUtvoALuE8mbLuYyuGccK4EEEFE6L5bW6dQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=3uDTysefO4FZdttGRcQGNKrxAKaP39FW2ypLbafXFRQ=;
	b=2ZlIO3IWy+Y7QXUB0gfcLQFSX3om1V2Z2+VJGLk4cUlqyAyry5Rl0KeWX9PLxZlmzgZF
	 aY/QskYrbp5B7niE8zkBhkehWFan4Q1vN60TV56MD58Dg2pi+qElJbB1/oNVSF5o/lCE6
	 5tbt3sNXFoM2lMRf1nPGGro0l8yO+RBIAmTr1VvfLhf5iq/VCuEx4NTkFGhIjLhzt0sbC
	 DwWbHbWSnYs7Oyh356I9Oy44jN1gofpwaJvjjA8Idh1GOBTnvAscEKx4X26y4mpRA+JUG
	 OcOk4EjbVWYGQcf0IDPHkqE0b5JA2optENzC2fO6jPc37gF78q2aKJz16Q/h4j0Sgww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ONomxHEW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13F9F606A339
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 19:31:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13F9F606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ONomxHEW
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55be673e029so42181cf.1
        for <linux-perf-users@vger.kernel.org>; Mon, 07 Dec 2026 11:31:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671870; cv=none;
        d=google.com; s=arc-20260327;
        b=F3qSrZcaKmsoNgPYeA+h0+JAOxbj4yUmIUPoYjQZYSlvhGrFSO6KzPb4YXQ8eeGLUM
         7Rfi3FUqv5weuJkQZu/lbHQaaF3WNgflyhhACHzkN/15E7sH3vjdp6sIEFcB/gf/6ODw
         9RepXKpcYNvdVYmMqnO2ATXU+KzLyxsJnpIvX/7GmdhepHisrFKZaGXEs6/rwYqx8fgN
         1L87BH9cBzrD5Podznjo5pEhLZPksGzSWQUYxymDfZ5K90xSvh4MaTZ4s3HuaBzchF2E
         7PWkn9zS+cPjDRj/idPlEcyW/HVuXy4QxjZNkVGHdEARh558xblrTA4dApNOAdutNfS+
         EOeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3uDTysefO4FZdttGRcQGNKrxAKaP39FW2ypLbafXFRQ=;
        fh=+POwkjJgT3Wy+Hzp+DVnfwJhqUZp+U53Nh2L0Ht4pGA=;
        b=sGgYZB5pkHJPYaHQfxoipcE18otmHhjm/Le4Lzf0aobuLKV7dK66x7I53SOUhzdZb+
         NRHjKefyUXFrznAN0R9GCcCIw2uUrPhmBHAXCM/gHcpAX3n3m59jfoiQJIY4/5xOtDOI
         N5DNJELxGOeuPwkeo2xyppJ6t3hMIVT7x/MsUwunbEdlgJJswM98ksb6v2r4+FdNcqZp
         L0aurryu+LrViqnQvLfDk0Y0pfXH0f6R4JkdhFERMkpH2YiDFj3ZeZjCSKa/UOwDCCl9
         jKi1tvNtB8nYp77s0M4vZoh9rnqtDdB4QfSrw7j0rH5utbLfxtMqa4RzUXmVXg9jv2bo
         6AMg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796671870; x=1797276670; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3uDTysefO4FZdttGRcQGNKrxAKaP39FW2ypLbafXFRQ=;
        b=ONomxHEWgBbbP96n5WIbrwDVEY2pRmkoiupVrqvyALuQKL+AHTsuu/7HVJZK6Zvf1D
         ZBCCl2Mns/2ES9MYm0rCyXet+SeaIYLdq+Zdn/jlTK0bL2NYig2G5Lvobyj/9hG7uQcC
         XXL3/GrLYOF/45EJXzLYHOnugxKzNb7bPSENtBkTEHQt86xamBptRSB6ACRQ3Y2lDrDj
         HKRgVdAH9zYE8xWzjMf/FesJoJW4eiaLAzqm5gwHhKbxM56y3j5ZK5W9kAwxouBh8se2
         x4Z+DbmeKe4uTqkYLaJMO6BxiidtSw3MeVlrKWuW+JnoWG8nFfXU4TQom+ZHa+x9pzd6
         09yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671870; x=1797276670;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3uDTysefO4FZdttGRcQGNKrxAKaP39FW2ypLbafXFRQ=;
        b=gU+SSAINZnZhoDyO3hvVVjW/7SVm9wXgW6MOk1itI/CXVlVrWHAoEXE/rxUkkSlnLl
         k6AXNwP5l2yTO0lQ76nLf58tHOG1bwZXlp/xQoRtbIXULsVeVkkcVIgBOuRCNm8HNvyT
         ThZLkbIe+//tBEfRwXhPnn91QL1+0F9ki7caSlbeBwP5JYS04bGyo46RmHXhDrfzqLMY
         tXLVQy0UnQOVrmiMreyUSGpHsq8pqZ1VhFT3gnecKO6vbtYjzjhlCP/6Osd03V/E9sRl
         /fZB5oFnH8aYTeBVML3FXn+7LvsBKCEr0MAflFNO7DgDT9pjn6ROZ7RyTrR/zTcA4e5q
         MMlw==
X-Forwarded-Encrypted: i=1; AL+hErGIinOUsSK5rz02oofa929xGmpLcY7+8d1kEph32IdgsMRvaDef0aKrrI/zrN7lWMr13biUm7gthG7hQNh/ppq7@vger.kernel.org
X-Gm-Message-State: APuU4Z9danrkJh0GI2Tx4IJVhMWJWXZbTrHWoOO1oUXehof890IikPGU
	513CI93iBpjoXaVVOACAzXCDsWdlotY/lHzS3BW2oa3XoyaQqlbaiukF8EBmt3WhHu2MM0YRTS0
	8I4gnzzTz8EP+b5wcrOe40R0WWUshFtDgAiHKGCmv
X-Gm-Gg: AZFdTZdhhbOamGrlBlnKQVHKFsnhlk00lanLjXlsHcuFHqDTjyFyUvgSkykbrgivlOM
	YcF/c4hKk407+L4D8EOJeHBSE7dZ5HZXLSXDgUpYmJc+FXkPpc6zcxcpVFJPOkJOhSHo89d8pJM
	cuCSMJtsiQVa4AQgoHdEDHsbGeA2bySdxIcW/2dnXJ+vY5/NfsAxwYFsfYw4rNxoPkmWQ3UAdme
	tnTZ54gU7u/2lPKD2zmJR5j1bIuy1UBXnR61g7YbeGtuK/lOInUZ9VfYUGepeOQxcbWDOa/gCb3
	D9qxRqLmIKbsog27BaDvehzXglJDsFlD6ioQfwqRFUB7TQR6+gErpBYc5BDmNQmfiAgQXa3eTjV
	2OV46xLv8aosv79d/6tPaDRY5G9aaX6vvgPk+HSnE0LK/5cPsvrCdiU47bMxCBiuXGj8=
X-Received: by 2002:a05:622a:228a:b0:55e:36e8:b804 with SMTP id
 d75a77b69052e-55e684967e3mr972951cf.21.1796671869369; Mon, 07 Dec 2026
 11:31:09 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125061523.1540234-1-irogers@google.com> <20261125061523.1540234-13-irogers@google.com>
 <a07554af-f6df-4a7f-a656-d01b8bc6ab6a@linux.ibm.com>
In-Reply-To: <a07554af-f6df-4a7f-a656-d01b8bc6ab6a@linux.ibm.com>
From: Ian Rogers <irogers@google.com>
Date: Mon, 7 Dec 2026 11:30:56 -0800
X-Gm-Features: Aa3M54oiid4ObWsFgWQoeJVMnFdShuU3NwdSZHiJrJXvzTFxbw2Re707CP1dkAo
Message-ID: <CAP-5=fX7JTcMOo2pxVzdzQvj9SDoRdmnCkn1=8QO4GLCGL0R-w@mail.gmail.com>
Subject: Re: [RFC PATCH v2 12/30] x86/unwind: Add Minimal DWARF CFI kernel unwinder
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

On Fri, Nov 27, 2026 at 7:43 AM Jens Remus <jremus@linux.ibm.com> wrote:
>
> > +   if (row.ra_rule == DWARF_CFI_RULE_UNDEFINED)
> > +           goto the_end;
> > +
> > +   if (row.ra_rule != DWARF_CFI_RULE_OFFSET)
> > +           goto err;
>
> Good: For RA rule only OFFSET is supported.  SP and FP rules may need
> checking (see below).
> ...
> > +   if (row.fp_rule == DWARF_CFI_RULE_OFFSET) {
> > +           if (!deref_stack_reg(state, cfa + row.fp_off, &state->bp))
> > +                   goto err;
> > +   } else if (row.fp_rule == DWARF_CFI_RULE_FP_OFFSET) {
> > +           if (!deref_stack_reg(state, state->bp + row.fp_off, &state->bp))
> > +                   goto err;
> > +   }
>
> IIUC any other FP rule falls through and is implicitly handled as SAME.
> Furthermore row.sp_rule is not checked anywhere, so that any SP rule is
> explicitly handled as SP = CFA.  The implementations for the other archs
> are similar.  Maybe I am missing something.

Good catch -- you're right, implicitly falling through on unhandled
sp_rule / fp_rule values (especially once VAL_OFFSET and REGISTER are
supported) would silently mis-unwind instead of returning an error.

Following Peter's feedback on x86-64 kernel CFI unwinding, the kernel
unwinder patches are deferred from RFC v3 (keeping v3 focused on
user-space unwind_user). In the user-space unwinder
(kernel/unwind/user.c and user_cfi.c), all CFA, SP, FP, and RA rules are
now handled via explicit switch statements with default error returns
and a clear comment for DWARF_CFI_RULE_UNDEFINED terminating the walk.

Thanks,
Ian

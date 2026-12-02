Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796230463;
	b=OYfWwVNRon5a1iWHzL6RDF4iZbn+EBYU5IdpI0kSGXV9qVNa8gSz8eHi6sSI9x6DeZlF
	 1R7U91PU7TR9QAulovBci7DmP6h+rIsUVZBFxuw7oMh+ipdFlLduOK2NvfyTCHvcQDfTG
	 KFIIjEr84W9EbIIcXBvV1VOlhbVo0ZWohhIPlnQbfi3bdW68KdgEB5LtQxFi9Lc0YmQyQ
	 iwacnJ4VDREJNHKK6tQK0ZCiTan82DSaZHgU/+36TfMiNuQkkc092X+fRoJghU440OR7D
	 CL34Ib/sjukDH83WWWfPs/nLRvNinPfpXnQ3dVkY5f2vCAxMhW+rDutofZwpYvagG9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cBx3pVpWcr75/akZcf/siPAgYHBkVy1Ko/PPaFGxKsw=;
	b=EI6rWY51htVvXlqsjILD+NT1QklkKLyCfhkl7MnC2TP1KsX2znbvc0VfTx0REDl6FjwU
	 zqpfPtQwvcdyFDjRtfV7EYRLqsKN9//NLZfQ9wcuM9G+YSgn5F2X40gqCzveEUiJH+ta4
	 TOXRgz/q6cY8DGPc6Lsilpwo0QAU/BpdInAX2tQgrM8mwlceQAQDDQbRXuH+/xteGafPC
	 jOpY8rAA0Y072FOtMF6Brszx1vBfcZaEwoSy7LZ0GZl6qA9kM8kFlMALMJJ43speiHVc5
	 +U62iqejUZMPdsoMekCIeAORiK8zZLzQlcV96ikp8LxKYSuTp7oKEZqYANWvs+/2wAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Fh9PnY1a;
	arc=fail smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3AF8606A32D
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 16:54:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3AF8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Fh9PnY1a
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5198302d38so1422188666b.0
        for <linux-perf-users@vger.kernel.org>; Wed, 02 Dec 2026 08:54:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796230461; cv=none;
        d=google.com; s=arc-20260327;
        b=iWAGjIq40U6pi3yDYCYLsZUpsDRvAVrOp+gRKsQArfzfqq2uswfIIHcBmjxLMFbxj5
         Xdxu3oqd2lSSusvebVPtSycLf6Vd+jVHwsTUsk3y6LM8uWg6aHCCrxe5fHPUcO1j4Q1k
         8lmIT2IO/t7jFROk9PkSxmq6Xf4SMe2+/PCKmaJXJdKccoW9OiEmWkWzqjtEV4NiaLN+
         67R0xMtvTM/UYTVyxMeXh5CYeDTDjru4iXwiydlU6Cx5atLN+ILS7w6/9PL9y6ZA/Zsj
         PtmfkI9WVdEdZfJzp8JaOnzu60imATd1IGSoT3MajqCuDEPpmypZVaY+j9l26Im3blDd
         d2LQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cBx3pVpWcr75/akZcf/siPAgYHBkVy1Ko/PPaFGxKsw=;
        fh=t1+hO1SKV7nkufEjaDshRlcAfWfcb8lF37ZT8r5HkE0=;
        b=CozZIVC0N8whCahbrvm83Q4Zb7WRyj8CUpONf780g1tsmPZ+hEu1u8hliVEyjjbkT4
         EaIzzgwVbE04f8q0aMUArRt3V8V7QQePd/S8AEpKVH9ffmEeaA6+exwvJCSvKBaPeZ1b
         OPwB+dJzy8hK5GcfoBF4Zy3ieU73NiC9wyMXqZYDOlgMrUgITLHrwb2MsImxSj95JaVU
         qCuuNL7jp6ol2JKKet+Rm47nDgWu5H0x2WecIJsYPIOzqlY6rVE9QJUOF8eJu0N2MTVM
         W+SWJ/oP2rjWw77ewCzu9I9Tm2lA2sEKHkTRDLfkCwBDc0SubgPsO5Ycagn40FB6wYne
         8HlQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796230461; x=1796835261; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cBx3pVpWcr75/akZcf/siPAgYHBkVy1Ko/PPaFGxKsw=;
        b=Fh9PnY1agGqTe7MCnQ2gLpY2lsXyBlmDbX8iZ5xiWhzD2YxpHQ+Gr1TWCjI18zUgcL
         ZiqhGqJn3U80lDl4S/3oz+3b1BvN3CoXGUlxYBG3qqSyhCC2l2biI5TuGCel5Dkcg+v2
         q6NKzFT9CzU3T7ytD64nKJh1HBY5d9tieb7Chn7uZDkItO2DByc5gDnrW5KkoQtVPTj4
         sc1kpk/0Hurn16cGjebmp1PpbIYuqZaYK2vJ7Lbedaaqk6ye8ToOAn2jlpRmuTigyQIE
         5UZcp5HXmmVNhmacMBHOE41BpEZCsLETFBexx28FmOgFmA45+jw7SU7RuTHO2T+TL1vx
         cllA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796230461; x=1796835261;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cBx3pVpWcr75/akZcf/siPAgYHBkVy1Ko/PPaFGxKsw=;
        b=DB0SZ9CGe43PFy63keYJiXNlWHEGf4llBU7ambVf1QVAMq8LIvtgsWKtWqay4qHBvV
         BDuKwjyo/x8m0FyIWmtLq+uq3ry2MGAy9QSyfLan1Myxkb7xuDjcCm33xQWaPjWHhQh4
         RQHNZvzqRpy1EdK+/BPAmX8ExL2+IDGtd2d3e71bwXuzWmVzMhsOyTD7kXHGVKG7uYRM
         dje2TuzbSlJzjFFg2MchtLbztQ5TMERabT9KCpMFm45AEMPUUQRvpjSmAx7vDPlOg8ax
         1jYKNPnseg/MAWPa8QHrMDHnV+U8e8mCv4Bv23GzP77Pw3W23tim5l07ZfjX2u+YTz2o
         Tn9Q==
X-Forwarded-Encrypted: i=1; AL+hErFAbe/Ke8vD/Qeydqi3ZqljALOF1fIjmjbyYXEWkaty9//AteVdeG/OdxkrVDC1ZU6iVj3Zwl4vXSzHB+NILJYH@vger.kernel.org
X-Gm-Message-State: APuU4Z+/SKaTfwBUVkw88eu4SPfTZ+T+jUev2bra6FjwC8ai/M1vLrET
	qIk07JkAkC6moIbiMlqdU0iL/Z1poskqR76aEzunDiYizbn4YMrNR6c4vejrcvBxnqNFd+wxtOT
	N1OMrWi/7/hG/kHbs7IhqWzHl5BXwA8inKR3/T5cM
X-Gm-Gg: AZFdTZf5ijgWSCT12BA71Npg8Hj0f0DX2l5wM64R/b92hgLKNCPHMsQ8YDm7Ux0TuKD
	e1Nc0Ps1aAzep7jXeJ12oJGPEBD5K6MF+2zodvxgvtZzBjEgAsVRKrtP523i8FBMIokxgswj7Sj
	H6/oTRPoGjbQcW82q8px6/FPNmT0giXvW7YGNGwltR0AgJ+d5xzQM9Xpzy2WQWIzE/U6WSpprYB
	88bb4A90QCuM01TMG3cJ9zcBiyCxeZ/ubWYugX/0yTjT0B8fzvlfMfjphPEiZSfOBrRc7ozlMVr
	AuOGEwy5RBsYV8sQwrlUY3BHDz5G++WTPABSXgxRO9eIbW6Y5CqfRXZoerNmMbpcDCO1uWbjGEJ
	rlOxtQdVtamkrI/2Ne8Uq+UPp0LT3W48W57x72ixK74K7/ZT8qA92vC5HsA2iWggbYb4qyEz3Rw
	43jnFka1GL6YjIXBLLQjxTsUTTdQRzqygBlmXZFDk2baE9yZbUlLw9fNiQna5/YqDcmQCWBfr2M
	IqSrlwz
X-Received: by 2002:a17:907:1c9d:b0:c37:8c7c:a840 with SMTP id
 a640c23a62f3a-c513a80fcb0mr3314090266b.18.1796230460752; Wed, 02 Dec 2026
 08:54:20 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-12-jthoughton@google.com> <20261202123552.32c99eef@pumpkin>
In-Reply-To: <20261202123552.32c99eef@pumpkin>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:53:43 -0500
X-Gm-Features: Aa3M54oaSUdvU3ORwDXYhZM02sfNqOfdf7zkNs5FPIhx_h14qA-r7HN_U7R9g0g
Message-ID: <CADrL8HV6W3Tfhd7Ghf4TtQPVioYws7zKfBBws8wQZZOZgi2Qig@mail.gmail.com>
Subject: Re: [PATCH v2 11/12] uaccess: Refuse and warn on masked user accesses
 without an mm
To: David Laight <david.laight.linux@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	David Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-arch@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 7:36=E2=80=AFAM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Wed,  2 Dec 2026 02:39:18 +0000
> James Houghton <jthoughton@google.com> wrote:
>
> > With masked user access (x86-64 and powerpc), mask_user_address() and
> > masked_user_*_access_begin() take the place of access_ok(), so the
> > NULL current->mm check that the previous patch added to access_ok()
> > doesn't cover these paths.
>
> Ugg...
> This adds a conditional branch to hot code paths that are pretty much
> carefully arranged to not contain one.
>
> The WARN_ON_ONCE() also add inline bloat (more so on some architectures
> than others).
> (The same is true for the previous patch.)
>
> Adding tests to the unusual call paths is one thing, but not to the
> normal paths which always run in the context of a system call for a
> normal user process.

Thanks David, yeah I think I'll put the checks back into the copying
routines and leave them out of access_ok() and the masking routines.
Christophe and Dave had similar concerns[1].

The WARN_ON_ONCE() bloat is real but doesn't seem that high; I
measured it[2]. Let me know if those results concern you.

Thanks for the feedback!

[1] https://lore.kernel.org/kvm/b7a920dc-a150-468b-bee1-1c2c22dd75c5@intel.=
com/
[2] https://lore.kernel.org/kvm/CADrL8HWVE7Zj+kFEZbrf16nmmdOONWpobZ7L0KBiD4=
-AcysFkw@mail.gmail.com/

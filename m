Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796229679;
	b=Lb1urq09atFewiLtnqdq/LUh++pr29OPKl1NnHhJcIIUEp313Fz3QLow2ArUflLX9xwR
	 et87gXCKIygadg0vAe5uNYkgdJHgjqaMd8ji+jOlEmGzj6B6upmEAgoZwC6evGcCm+qw3
	 ewkpjtLS+6GlheIIT9UTjz5Evv/LCOapwCpILw8by7kd68w+NoNMcNRFCf2f6Z1oQh2Qi
	 cnG06+KZcBnt1RUFi7QN8KRCnVUiYAk+u+65i2YkIFG98edhNGCddeR8VLMy9qZGwUPDP
	 0Gm/oYeNHJQhTSESUeLrSy+QoU/lBGsevrDs9qt440ppYdZRWh63hFoLK7BIQwx51/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VkB/j9IY+KR8BTJRYWghtN0EmM7CnZaMkFclM35z97E=;
	b=H1byVX9vaKzt26RwmpNl4pOCHeTqJ9vP3XnAI2ucAal0jd0i676SXKpHaBy4Am5bPuNY
	 LHWLdrL2eUK6+mbGtlf2I5rNzO86gFYursJPLC9UQejZjL8RheuRPYv8K8oGX0BE29KRr
	 hXkc76Pq/w3y774N5o5QUmCZx9rk5bjUQ5hOEJNwz18uPOYwdB85tv40AHhIDcUhXEcXe
	 1vKRfYydTjzEd+MMf/+uoM6w+ugsJfr5FaZYhqE7bNDmetB1QbEL45fZ3ZrTT6GrtJe+V
	 MmG4nIooQB2t9/HAdB39ABKBC/AwQY/Gsew+/Wj3iDH9iHa2FNlSv+P27SlOvdfRSdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YLHuVWcL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66129606A322
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 16:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66129606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YLHuVWcL
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c516a1623d0so1722246166b.2
        for <linux-perf-users@vger.kernel.org>; Wed, 02 Dec 2026 08:41:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229678; cv=none;
        d=google.com; s=arc-20260327;
        b=Dm30pfGd2jBBEmDmV2MqLNFpCJezU3WeEl9H1dc8Uxq5RInmFDkPVMtJhMIQJsgota
         wIlPqxpT5BJUvGqjaAX2uusNUJB9ZEYEmh0xoTNfvwKWxR822bGz/IztTU9Huvl5kkdP
         BVbl4m3iBOz/I/SWF0aekdyYjFjy44d2KKGRz/epDkmg0SND6Aj5Tx3Dga4Dcfp2t+Gn
         n7movcNwfeg6Me6xZiOfBjYVS76FS4nFgnUoCIRJ8FisGFbbnEZVprVnWThmwhpMG/8U
         0SF5Ndlz1vfsT4+QZXME8Rs5tOKcXzIzbNixS+Nh/mZJABzBjlVFpFSFF/iuosvbgXvQ
         22rw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VkB/j9IY+KR8BTJRYWghtN0EmM7CnZaMkFclM35z97E=;
        fh=UskQ7hu1/7qS6wlEsI6P6Ltju7wKTvCVt5HrmtetQNQ=;
        b=qS10VU8f3OsY6HxzJtgR309gDNta9H+xEyG3iNTCL7/jcyoA7hh7ps9tiB5fKsJara
         3/MUoGdd9G6kJcCQ05XHrB0urtc6TxqL0uUTWrTreJGVYUx5UkPAcYonE7C9uoPsbjbn
         svRf2H8At8P+mOfaNlhuVtKb6KuH1cdg2mSh01R16Z1qGjAxkarWUtxBLpQBXxMGK5LY
         +1NfpLPxvOfsYTcCQutvXcpz6DRrBep1/GS3aTw4GbPakEmwWwinJe/7dfp4ck5fOqAh
         CdnRWj+yKTogzhIzQaVGOCiG9+nPEmqVUZjZksMETl087gnT3Pmo4riY2J9Eu61+12ix
         8FSQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796229678; x=1796834478; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VkB/j9IY+KR8BTJRYWghtN0EmM7CnZaMkFclM35z97E=;
        b=YLHuVWcLJQy82n3iq3b7BjtKd8jgtGm65AJL+30twWNAP4WkoU2GHwUMnaoattCgzH
         Fys9xuqvzOcvFsRmRGVoA0F8N4UgBWe/adDD5q2lyxTJFNWLCDYuqAMnjsX6Q8+UdXDu
         ulLIb977cMFjNJdwnK/yUiZHtvl4Ox00UzJ9dCPg0iSXzqtRVqovOm3b7tbV7D98Blk9
         66M/wy2nBJ3y0sfTq04LYmCNI+YbfvAZfZxQqoF6O5MsGm/JLpmPniClL5VoJadXi07m
         eTPYYpHVPedBVtYWreyNJXuSVLL+1bDQGXbk4Ri7UgGXnWHyVhIVac1MSgtZwSYE4pGE
         wbLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229678; x=1796834478;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VkB/j9IY+KR8BTJRYWghtN0EmM7CnZaMkFclM35z97E=;
        b=EyeuSp/ozofOTs+hl6dzWFVCBIJYTGJx3XfdgcGt3tcNzQYGYiilZ0ivaEz1PExe8N
         AAy/04oXzT+0DY1VaL63REFZONoVGwv1Zok6mrRlVLwyitXZjB6sdjhuXVg7MM91b1rX
         obgUSuod5AM7/yFZIn1VP2e8kUi99zcKieCnIPn5XNL5iJdTI4onM2ur170n+/sPCdkG
         BEgHkhWx8eeuXO7EMX8kpnrxV9O7occ67SJXXyaxXKGOseTg02NGpfPPLxyfzZ7iAuBk
         my8K5SsTE0pLPQpLmVT55ktk2Q+CwsUbNdrWlz8kxKPIfbdc5XpSSowHnv54CLEEuMnz
         HR7g==
X-Forwarded-Encrypted: i=1; AL+hErFlgZEyvSpdqN/zDmGsTOfJuLIi7vg1DmE2kLLteM0ipr6SabXynu+ydkPwD4cZdX7S62t40OiZv1wmne+CKBIg@vger.kernel.org
X-Gm-Message-State: APuU4Z+TDRgLM1kRKTLbLO1/X7g2Isa+cO3zGrsQR+bqK35ahmY30A3k
	8ZEsGwH7IwCpnk0EGFLBHsIP+UHKGrO3Jyh5wkh7Enl+6dV8aaNUMxePfg0/7PlCLvUSBOAFN/c
	jF1R9MrlNRvLX3xfG7fGTtuhXuUjrSGvMowAM3Yzj
X-Gm-Gg: AZFdTZfx6thL2JYiShI/matogGz+jEMclFV7q0G2ZM7hp81YEd0dzzDGwNh6cHuPog/
	qkMtGB2MbtekR7LFv1OdLdWCj2LGPXCETouQBJfGARksM0ibitjfMASyy6qCnDB92xwj1Nd7HWq
	24zdW+5V7P8TmqPhgfhcdGmMuEAqg/JPotGSYQArlezMcyxlkvKOoTcdth5hu43HkVK9CqHoNqh
	NaLBVrxw7gm/Oaj4b7TriXAGgalN26DawMb+Kr1ivlq0HBqJE1cHlrIO4OH39IBUJ1/EttTu68L
	9gr4Ikf06TG9BhumcXelC5biEju9Ievf0PGXHlwJGUwAIx025Pob1PGFWj3rICOQ4I+SMFyHWiQ
	vcGJff/edzWHF9a/ge+AOT1WnzeNExIZF0p624/vUNPDCDm3LB272q1k5n+DMtlu5tNpO73VAHF
	/rV6X+qR0NVsb4qFcRG2897qpo0DEAFm4ferGx2ljxVVVjxdv3MpMu9xH3z/hdBvoBZeWA3vGOp
	2STpUf4
X-Received: by 2002:a17:906:2b0c:b0:c51:22b1:e797 with SMTP id
 a640c23a62f3a-c513a5e20f4mr2738356966b.10.1796229677262; Wed, 02 Dec 2026
 08:41:17 -0800 (PST)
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
 <20261202023920.595207-7-jthoughton@google.com> <DN9Y8L5AIGLD.W827PTR0U1KG@gmail.com>
 <a611a1a5-e20f-4ff1-aeb1-520a307e6d30@app.fastmail.com>
In-Reply-To: <a611a1a5-e20f-4ff1-aeb1-520a307e6d30@app.fastmail.com>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:40:39 -0500
X-Gm-Features: Aa3M54qH3Ajv-WFQHf57TkKQIP6_G21Svxuu-7JqNiv_3bwvOqZ9hx-qfTPH_MA
Message-ID: <CADrL8HXNem+4wdiWfbMURp=wLwRaocEwX0PHNEo3ajgPzBkbew@mail.gmail.com>
Subject: Re: [PATCH v2 06/12] bpf: Don't read user memory without an mm in
 tracing helpers
To: Arnd Bergmann <arnd@arndb.de>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Sean Christopherson <seanjc@google.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	"David Hildenbrand (Red Hat)" <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	"schuster.simon@siemens-energy.com" <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	Linux-Arch <linux-arch@vger.kernel.org>, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 8:02=E2=80=AFAM Arnd Bergmann <arnd@arndb.de> wrote:
>
> On Wed, Dec 2, 2026, at 05:07, Alexei Starovoitov wrote:
> > On Tue, Dec 01, 2026 at 06:39 PM James Houghton <jthoughton@google.com>=
 wrote:
> >> +    /*
> >> +     * Tracing programs may run in any context, including kernel thre=
ads
> >> +     * and exiting tasks, which have no user memory to read. That's n=
ot a
> >> +     * kernel bug, so fail before the user copy helpers warn about it=
.
> >> +     */
> >> +    if (unlikely(!current->mm))
> >> +            ret =3D -EFAULT;
> >> +    else
> >> +            ret =3D copy_from_user_nofault(dst, unsafe_ptr, size);
> >
> > The nofault helpers exist for callers that run in any context.
> > v1 had the check inside the helpers. That was the right place.
> > Nack to v2.
>
> Looking through it all again, I agree with this now, as it simplifies
> the rules. If {copy_from,strncpy_from,strnlen}_user_nofault()
> silently fail on !current->mm, a couple of patches in this series
> are no longer needed, and James has checked the remaining users
> for correctness.

Thanks Alexei, Arnd. I'm happy to go back to how v1 did it (so we can
drop patches 6-8). Here's a WIP of v3 if you want to take a look [1].

[1] https://github.com/48ca/linux uaccess-v3-wip

Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796918150;
	b=BlI2gjYjyzhajRoC5RWn7N3HBAFH5z8pjwA0YYln32PP8YG+MZguZhndf1btkhslmoMi
	 UyyqMB6G4b6FFyJiENj/4kWT2WYq9kHukUkgpQB4fvFlwE1yd4z9cTjXMArgrvZBB4gJm
	 UB1+gbfiBeXjrW0Cfd3oQ+zVGbmVQ5FwB7Wf+EBRk/o7QI38tk9yMS8VafJ82UU58TWJm
	 pSP5TV2x+BSY+TgkgSQGuFuSWjSuZ3rH0rxVtTSn2HoJ85sG9Hq/AWt3wclmmrtPdNGzr
	 ybZbjlukB73yyJb2z4iddBzjkKj1OVGkCfus6ew8xMu1648jYPg62q4XROWHc58Vr4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BvR8ROKV3uLChetiQzJpPEKDvqAvYjr4Mhel/LXnOCU=;
	b=07QA0QUpxHFFvShaQTetAMovIe5Xtcurzmy8hlDiHEG0DJodFvAtfrnOeXzMx/m62D5w
	 pqfgnBaMvuGfvNeZPD49cjkMAyyVwXbbJOieyDSjeGGJFJX0ZlwtAEPceAqQc94BNVN1r
	 PoyW8vIzttbjONHi4el3GtKoVzXcrj7Sy/Dx4ei/QrVLiYa4DuwxsjN6lCkYo6QOW7ZKy
	 j9mKzS9ehj6POyKNUttjFADB+mBk2PImtHgE3L0tm4ieba+9MTz0GtY+en8ieeE+UZ9pP
	 bzBkqzNdNhiU6oisbLN42G2W+PPR1GZwxle/9y0HzKVPP3ACaq3gnXLTc6E+OjT1CTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ari06EuB;
	arc=fail smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AB52606A338
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 15:55:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AB52606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ari06EuB
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5235be7be9so328263366b.2
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 07:55:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796918149; cv=none;
        d=google.com; s=arc-20260327;
        b=FFQVx6YMhL2sS4w03r7BCMsohAVNYvC5wrg5e3Yz8hfhhgcPXN4VwTQ6Cr3XOnlhLu
         563Hygw+fpEq26seoxUWnH7aKgI8QBo8rGFCmorB6YpmnSKOJ1IVYO8uUZ6ryjPOpKYq
         i6gKEpY8Hydwz98jbaqCRU0Lnxr86DcgVvyXKCyA6TC6yrhIOeMcC7SnS2iPThLY2bc0
         XaMQ2ut2dwPPj6lCtJ7ZmL1ZoFHOTm4vPpVaOTV8J9OEujZBqPzns/Vo+I3douL2p85g
         PORh14r5FIBJIUVJny0WV4S6i53fir23jiAfyKvJPtnwzOvy5wgIZ4/ohCdZ3wDSFgL2
         5y+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BvR8ROKV3uLChetiQzJpPEKDvqAvYjr4Mhel/LXnOCU=;
        fh=1kEcI80C1qVqWbsbCO3rELDQk+coDCSHk/SmSEPsg7s=;
        b=KQn4IG+k23E29MfuN5/Ck0Rt8AyZNeCZZpnKF7jOeKS//t9S27rAe/z5zrOyFxPSdU
         N5NbUhdIm8m6oXmG4rHjUtS7i/inEGPgzVuvoeFspEhT6edw2PxtX5U+6FplKMejaYwn
         lUwysSClx1ZoDviU+FoUcRImc0zBj99xyyRM30V/gMVDlEslWtpsf3v/0BACor2NcHke
         xTA9p1fx1VQq+7XSPfaju7rXdUIqo9ijJXNIvzoEFwpzhWBmEwp8gehR8EP04wqtxd+F
         2utgzG81NzOC6nggOQZeME6Ij9GvqaGS943JYdL20m7T7EpVZtYgIbD764KyKsV2UjGo
         xefQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796918149; x=1797522949; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BvR8ROKV3uLChetiQzJpPEKDvqAvYjr4Mhel/LXnOCU=;
        b=ari06EuBjftn48efT93JjEuTj+0ggs9/G8BTsKevIg8DSLKw6aE8vjD0ZETaxQkU1K
         0oogiivGXWQ82/g8EsK0t0ZxiIbJBwUUIUzTWjmUGao97viUraFb2VoIa4x+A8WOnyZO
         BhEnGGgTsHu9JksARYOcFHEcPQJchuxsceWy+gtZNMY9XrslrxwlS5qjxqPZ/PCPzRNl
         Hj8Ui/HLwlp/1nHQ2gqAFbN5SwCFtn1DqL0+eutUCpcZ5UMC8yXHjQuXZqbY0g+ZsgXH
         yzszYqqQnK50BoyxE6WaLqFqBJ+mW7JBp6HuO4LanoX8bHXduncf4o6vz4W1W3XKj1GP
         h/jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918149; x=1797522949;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BvR8ROKV3uLChetiQzJpPEKDvqAvYjr4Mhel/LXnOCU=;
        b=tSXWEfZURzH+kLjlYr8PcnTH34EVXSeN/VjOwyxNHqdtiejzQwsggTQI/YxJaQgZiR
         5POFEgywKh/PdCw0DuOR67XEypTDES4Yhp1WvlkhBTGVdbcmlcGaU7CMNyNmECVsteto
         34DhwjZJ4N6fKwOlAOPsu6wod26IF2XDH5exWnCOA/XuWtnAa7Wg1nF3w1pjs77UP2Hn
         ZwjepxcBTspjAb04SP7w8b0QhsyG8Ak43r9RYI9XS3//D0BoABHETJ9G1k8KkqPp1HFg
         5byH4mHIOdUnBBA5lojNH9cyQ6OWyIuvx/5+HHW6/0W/T836oo4cDLzECOTIh8oPS0Q2
         ynvg==
X-Forwarded-Encrypted: i=1; AL+hErHACqWw7aLA7Qkrba9a51Tj1vmgIR0uu/7MNXnm2GTfQh0HMEXerht8Ogs0mYtjtuxKiDB/lKYOC7urSy/V/FUb@vger.kernel.org
X-Gm-Message-State: AB4q+uG2CuUS4f0aDtOzUwRC1gvBlDXyABZQknG/gjBOkVSsrUSsYVxZ
	j8PzqjpDBTvhEnlIi4vt7qkPkQKHIFCnvZZrW2q+vtl7fGmdoYhxFjjCmsQbYOh/9IYgsQOWqDI
	i0BawS2YZPRN/2ou51XHI6EP8lPsUHws3IMGUw6F+
X-Gm-Gg: AZFdTZcBtnH9WOcCuJo5AEFenQkN2afVmmEu1QMWVd50ns1lkOX5CvM9RRsHo6m2094
	R4obkEgHpbkeVPRMnA9c/EIG17Fytya/OGtdMc7vrC7k6XtmaK8Q1u8q4IJkEuaicmpER6DD+EN
	7BgSQ8M/KnVHjjxarA9pLFiSdh95BijmkU6m6QlGAxv2PDTB/XsEVvEALRmNB3yquiUIkEW/IhN
	0+/qJJ4xoybFYfN50dVpJNuLdSpiNKNMHOTexrIc6q13lpNBXmH2idH7MB35AGxqGHJCc0bG6Fz
	zwwXz06T6SzBjsEumqbdJWA/SkXuRKj0UJM2q4AJpQWssAoazns+lWSfpmxQ4xNlFjHW03joihl
	MGdLujY6EDP4DmSoJg3Ck8q4lh0Tj7RKXgH8GfEESTofel3bG69fWItuFGoY81Gwma9cN3HVTSN
	QaYQv+n2uSg1sg41B+ru8CDmOaQLxt7Me3uc8AKpAA0Q1REnn7e4MLGxAsU3sc5IOuP8Ad5Naoa
	DiGAhMwZeay09ECychq5/SQgtSiZ1vtD0k7T2QfVPcAuh58dhYk7Q0=
X-Received: by 2002:a17:906:3e11:b0:c55:8af2:d1d5 with SMTP id
 a640c23a62f3a-c559647436fmr348550666b.39.1796918147961; Thu, 10 Dec 2026
 07:55:47 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209163830.476066-1-jthoughton@google.com>
 <20261209163830.476066-10-jthoughton@google.com> <20261210101100.143fade6@pumpkin>
In-Reply-To: <20261210101100.143fade6@pumpkin>
From: James Houghton <jthoughton@google.com>
Date: Thu, 10 Dec 2026 10:55:01 -0500
X-Gm-Features: Aa3M54q-4iNP2XkXZGRjHg7-dh8gFNsZnWTufnG39vMD4lLJPSxUc1Iz4nKsUCY
Message-ID: <CADrL8HXiSc-xi1Ni8vE-Ds+=zNtLM0LFy-125qgYW72rT+m_iA@mail.gmail.com>
Subject: Re: [PATCH v3 9/9] uaccess: Move the NULL mm warning out of line
To: David Laight <david.laight.linux@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, David Hildenbrand <david@kernel.org>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 5:11=E2=80=AFAM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Wed,  9 Dec 2026 16:38:29 +0000
> James Houghton <jthoughton@google.com> wrote:
>
> > uaccess_without_mm() is inlined into every user copy, including every
> > copy_{to,from}_user() call site on architectures that inline user copie=
s
> > (such as arm, arm64, s390 and loongarch). Each inlined WARN_ON_ONCE()
> > adds either a __bug_table entry or an inline slowpath call.
> >
> > Keep the NULL current->mm check inline, but move the warning into a
> > single out-of-line, __cold function, uaccess_warn_without_mm().
> >
> > The trade-off is that only the first offending access in the system
> > warns, rather than the first one from each call site. The stack trace
> > still identifies the caller, and the access is refused either way.
>
> This also adds a function call to a code which might otherwise not
> contain one - so reducing the number of registers available.

Yeah good point. I don't think this is an issue. Maybe I spent a
little too long looking into this, but I wanted to be quite
comprehensive... :)

s390 is the only somewhat concerning case, but I think the text size
measurement I already did shows it isn't important. Let me explain.

For architectures that don't define INLINE_COPY_USER:
 - `copy_{to,from}_user()` already calls the out-of-line
`_copy_{to,from}_user()`. Perhaps this could be inlined with LTO, but
my tests with CONFIG_LTO_CLANG_THIN=3Dy revealed no inlining. (Results
below.)
 - `__copy_{to,from}_user{,_inatomic}()` on powerpc/riscv/alpha calls
out-of-line assembly (like the non-s390 INLINE_COPY_USER cases below).
 - `__copy_{to,from}_user{,_inatomic}()` on x86_64 is genuinely a leaf
function right now, so that case regresses, you're right. But there
aren't many callers, and I'm looking into removing these entirely as
well. (Perhaps this line of discussion will come up again in that
series.)

For most architectures that define INLINE_COPY_USER (arm, arm64,
loongarch, mips, sparc), notably excepting s390:
raw_copy_{to,from}_user() calls assembly defined in a different .S
translation unit. AFAIA, the compiler will never inline this, and no
forms of LTO that exist today will inline this.

For s390, raw_copy_{to,from}_user() is in fact inlined, so we could
genuinely be losing registers here.
Some .text size results for s390:
 - Without this series: 21,008,672 B
 - Without this patch: +46,195 B (+0.220%)
 - With this patch: +54,440 B (+0.259%), delta: +8,245 B (+0.039%)

+0.039% extra text doesn't strike me as concerning.

For completeness, here's the __bug_table size:
 - Without this series: 178,480 B
 - Without this patch: +19,152 B (+10.731%)
 - With this patch: +96 B (+0.054%)

And the x86_64 defconfig + KVM, CONFIG_LTO_CLANG_THIN results:

Non-LTO (LLVM=3D1):
 - call/jmp to _copy_from_user: 808
 - call/jmp to _copy_to_user: 660
 - call/jmp to uaccess_warn_without_mm: 54

CONFIG_LTO_CLANG_THIN=3Dy:
 - call/jmp to _copy_from_user: 808 (+0)
 - call/jmp to _copy_to_user: 663 (+3)
 - call/jmp to uaccess_warn_without_mm: 55 (+1)

Thanks for making me look into this!

James

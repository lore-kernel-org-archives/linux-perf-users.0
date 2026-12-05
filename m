Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796487132;
	b=04WcMJHvu4LBMrzywDHG5Z7oGTSDkGQufpwOoz82oHuZktwfBHDn2g0jMNUmSexqFKPJ
	 H0pw/XcA28l8f0h0bbDvQakM8k3r3KkGGhlTBzSrixOeZalUbUyylCwpw1y3XJLrJvtxz
	 ec0IYay8OpeCvgx5AEitrm2Zcv21i/LndqkJUL5fyo6h5hMrWKQW4gZcXNH/L4bvLVCBb
	 S0pZbwUMslEzSDPy4Qot6HzACO7xMYkJIjnlQNPge425hdGLEatRWisJmsi651wm1IPzJ
	 xy1bQcpOCfcSPMD9Ziltyw03cHuTaupxxF/ggoJtCA2ymz5h/KiUEjIxP1w0ojHQHQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796487132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JFNkra2Oq8mYR9ESqpv8u3lo831Hd3GqLN7d9zpoa3Q=;
	b=bDdibxoyu3AWh6O4v09u5tI3IFkOnfObeA34OLnv60dETCZ4tHF7+PhJuvv1IQKqkble
	 rbcVfUQB9InJxpBZq9ZIkFH4Gf6MBFD4Xu5hj89z5f/Etg0eJgklsnWmzNbmVXqo53lXB
	 o69MKfwUYjbXXwuv8I5VydxDhTvUhyTkiWH9g8Y8UugHDOAkA8NOVHczgvMH3O75rbT4k
	 HDXTFSbtY6u+k6OcEDTd2gDhW70AiYB2EiRRzXXeEaZhu8l5D0v4a3wjcluUG51NGk+zS
	 /mAc79PeODaqnu9oopLV4f3JrR8xmOttFeRI5yVkQmJG4PZmNXXyzZC5uc7IkOlEecw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EfdQpa7z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C310606A32F
	for <linux-perf-users@vger.kernel.org>; Sat,  5 Dec 2026 16:12:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C310606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EfdQpa7z
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-54492d8a988so164691cf.0
        for <linux-perf-users@vger.kernel.org>; Sat, 05 Dec 2026 08:12:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796487130; cv=none;
        d=google.com; s=arc-20260327;
        b=h1PJGx5hxGrP2XeAZ0FV0XK06aEXHFl449OWKT4pkOyyPlyw8frXWTH09NSIWCYtSl
         ukMuQzN3KXP9Jzx6xNQxVl7CkHtELcmDa41e19IRE5JIkJSKzgObSVUY2eOTce1TOxpl
         0AwdkbEPED34WWE4uhYbCEmqOn9MiYusfNpMo35edBq3h87MXxhzLeSK75X2HdbfIml/
         CM+UdzmbZzwzbVD8e6xjN94CvOUi4fuKk+lTK0y/PjHf6SoOwPBQF6ZY5mpqmqX7WEux
         a3NXOVeuiYhQ34/6AC2lZnad30GDWpFD66g76lmOd1VXz/y/0BIznUXTsPTQcDXbbdgt
         lUww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JFNkra2Oq8mYR9ESqpv8u3lo831Hd3GqLN7d9zpoa3Q=;
        fh=A0nEBEP1UUQzYSQwvGWM+9pANMTz34uuoLGF7gb/qmY=;
        b=aRD3cWPziEa0oJ+2gUw0vlEnrkhIQJWlZt7nsk4/BOrXerZUSs7FOw/Z2Z5XmMCIJA
         lJD4olSE50H1Q1nvl/vFW2IwaBui92xFBeTizEKQUQghaCgmKq+W44+fcIzHzI5BxmN2
         QlRGRwL3WQMY8DN4WGXRdqn7/kpTB7YMKAPGPo9PsKp24XTGDXvJ9hNbfyckcCqsK8Qn
         +/auUlpc/cGIQdgfLsv1qizuwUjGqTWh/VADAeCGgr7S7tQS1hlNJGaANH1yd73jinc1
         /FewK6Ivi3BeX1+TpV/51ToRoohNOCzMVH3Y7AX3ELIt5k9ZhHrFGtZrBC7X5qIm8CYW
         3b9g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796487130; x=1797091930; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JFNkra2Oq8mYR9ESqpv8u3lo831Hd3GqLN7d9zpoa3Q=;
        b=EfdQpa7z7tgNdYcQUux1Gqr29HGwfY4q3PiAW5vM6yHzZRoIAOuJVAMVtTL/6Gznw9
         ht3G3/I30E/bwHkWh3cEaa9ij6yXjcc6ZhhD9DC4++vjUwPinw4x7Qaddfon7gbz8Pgg
         0DMc6sDKa+ZgnDmkMsOuoubv2JDK7OVGiP3a6RWUJHTI2TaStI1fJxq48Kyf0vGuHDgq
         OQsriCtDzTUFFxMpt74qqtjVZAuzzO5EJEkCs9JXpqoqRk6Uvyf3ifoTXDKtkVmx+oKl
         Z0SOBNWDOOELwuaSfwbrurBEdSQXdlGHZbwL21SKhXnXyIn/2z+IBRT/dXZlaO45Kxsk
         suZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796487130; x=1797091930;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JFNkra2Oq8mYR9ESqpv8u3lo831Hd3GqLN7d9zpoa3Q=;
        b=DMJatMXav+j2ddlFg5ThvBPCft9UnOJsUuRRAdRv7F9P8X39DomHlBgja+Rfroiwk0
         +RdakLBD8PxxfF6TJXBVUAFrByXne4uh/GBQPjUiRXeFOf+VAswZtUAUVxJS7wMx9j5Y
         13j678ddZDtOa2a7DaAwTXMFjKc0UzClCwcbmxEZdTw9os6GaDCBf4f04P/jyxUdhVgL
         ldnA+lIc1NiV/EuwpCtStKno5Z+hZEZAfMKyMLIaw6QC0xXzvI5s7TP3EBgeozK1hqr3
         Pk+gUXOCfWleHU2IMz+r0QaZQwXNEyahWMEUlErQig8XlIADzPArY4Kynf94tZSzpVop
         xOUg==
X-Forwarded-Encrypted: i=1; AL+hErHpLrj6P9DdMghpIPxUNvlG6x8zQfyzepoFSRVLemXTBn/DNHZOoDuy5fSAIihV2InbzzmqVqo1wbnYk5AlIkCP@vger.kernel.org
X-Gm-Message-State: APuU4Z9OjV+YQGdMtXGPOFrMmel87RcrDcLnSJ81Wi7cX4FHayawOjOl
	Am0k7pHG4BmKHQKVifltGOemv8Q9r9f8pbwSd9boUWM4SuaODWC19sBLwcUI0spXyuLaob/Wfjl
	7619/LReI2sf78LqYjc7aJwZyFUtuoQK31EjU1Gol
X-Gm-Gg: AZFdTZfRsyqvJDtMycmwkYgX4IHgyAUctLoegPek7G60+dx7jgNtsvtf+khdAncm5F1
	pvnvO84CNhR7v+kM4eK5xUaLaNjZmMzidU3TbJUtZRwC3qL0pYANOR+c3XvG7dWYO0rUVs1UOTe
	xo5j8HPTI/J4AdoMnmY/MaudDXvs01Xk5/xDnch0F1QYAVinIfOTo57nMRxcxnc9jBKL/PT+TOb
	NKeYyR113ZvMzqfaLS0Wwq22dS6/gWah3Dac0icJdD/E+PsxiP1qTBMsPD8MRtpCaP756Isk3wx
	jBl+eKnmTh0qErFu845mNk2PQ7lWGDJ+8cp97pcd8zuwf21vGusIzfDZPUeUAPytl85zD9pxOwQ
	ohMaOlr/eo2mU95UZAl0mWbZQZT2e6sQAD8jH
X-Received: by 2002:a05:622a:c8c:b0:55e:36e9:e993 with SMTP id
 d75a77b69052e-55e4877dfcbmr5827401cf.26.1796487129806; Sat, 05 Dec 2026
 08:12:09 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204011619.1955782-1-irogers@google.com> <axO9dKDMajQkON36@google.com>
 <CAP-5=fWcuZdEsWJX4=kxqA-7j+NyaOMMK05QTn6dZFvmrM9UQg@mail.gmail.com>
In-Reply-To: <CAP-5=fWcuZdEsWJX4=kxqA-7j+NyaOMMK05QTn6dZFvmrM9UQg@mail.gmail.com>
From: Ian Rogers <irogers@google.com>
Date: Sat, 5 Dec 2026 08:11:58 -0800
X-Gm-Features: Aa3M54p6IVZwGNwtyU9naM2xnlButGZYvst-PVCvTkFjEX6BgwIgoyBm2TCjlLo
Message-ID: <CAP-5=fU1jNNtkMYE4x4O0SZZ1L3ENZQ5bGCKNKMBdgjmfGv39A@mail.gmail.com>
Subject: Re: [PATCH v2] perf build: Fix bpf-gcc skeleton codegen and CO-RE relocations
To: Namhyung Kim <namhyung@kernel.org>, Jiayuan Chen <jiayuan.chen@linux.dev>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, bpf@gcc.gnu.org
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 7:54=E2=80=AFAM Ian Rogers <irogers@google.com> wrot=
e:
>
> On Fri, Dec 4, 2026 at 11:29=E2=80=AFPM Namhyung Kim <namhyung@kernel.org=
> wrote:
> >
> > On Thu, Dec 03, 2026 at 05:16:19PM -0800, Ian Rogers wrote:
> > > When building perf with CC=3Dgcc and bpf-gcc installed, commit
> > > 63bdd143c589 ("perf build: Support building BPF skeletons with bpf-gc=
c")
> > > selects bpf-gcc -O2 by default for tools/perf BPF skeletons. Several
> > > BPF skeletons compile with bpf-gcc -O2 yet fail at runtime during
> > > libbpf relocation or kernel BPF verification:
> > >
> > > 1. -fivopts strength-reduces bounded array loops over BPF map values
> > >    (such as bperf_cgroup.bpf.c) into PTR_TO_MAP_VALUE !=3D PTR_TO_MAP=
_VALUE
> > >    end-pointer comparisons. In kernel/bpf/verifier.c, is_branch_taken=
()
> > >    returns unknown for non-packet pointer comparisons, causing the
> > >    verifier to explore one iteration past the map value end and rejec=
t
> > >    the program with -EACCES. Pass -fno-ivopts so bpf-gcc preserves
> > >    scalar loop induction variables.
> > >
> > > 2. -fipa-sra and -fpartial-inlining outline cold tails of static BPF
> > >    functions into .isra/.part subprogram clones (such as
> > >    task_traced.part.0 in augmented_raw_syscalls.bpf.c and do_exit.par=
t.0
> > >    in syscall_summary.bpf.c) without .BTF.ext func_info entries, caus=
ing
> > >    libbpf call relocation to fail with -ENOENT. Pass -fno-ipa-sra and
> > >    -fno-partial-inlining.
> > >
> > > 3. -ftree-loop-im and -fmove-loop-invariants treat CO-RE LDIMM64
> > >    relocation builtins as pure loop-invariant constants and hoist the=
m
> > >    out of bpf_core_field_exists() conditional blocks into enclosing l=
oop
> > >    preheaders (such as cgrp_old->ancestor_ids in bperf_cgroup.bpf.c).
> > >    When the guarded field is absent on the running kernel, libbpf
> > >    poisons the hoisted LDIMM64 with call 195896080 on an unconditiona=
lly
> > >    reachable path. Pass -fno-tree-loop-im and -fno-move-loop-invarian=
ts.
> > >
> > > 4. In sample_filter.bpf.c, accessing members inside the anonymous inn=
er
> > >    structs of union perf_sample_weight and union perf_mem_data_src
> > >    through preserve_access_index kctx->data causes bpf-gcc to emit CO=
-RE
> > >    relocations rooted at anonymous struct types, which libbpf rejects
> > >    with -EINVAL. Read the named union words (.full and .val) into loc=
al
> > >    union variables before extracting the subfields, and drop the
> > >    redundant __builtin_preserve_field_info(data->mem_hops,
> > >    BPF_FIELD_EXISTS) check (mem_hops landed in v5.16, whereas
> > >    perf_sample_filter() already requires data->sample_flags from v6.1
> > >    and bpf_cast_to_kern_ctx() from v6.2).
> > >
> > > 5. In lock_contention.bpf.c, collect_zone_lock() and collect_lock_sym=
s()
> > >    use C offsetof() on preserve_access_index structs (pglist_data, zo=
ne,
> > >    rq___new, and rq___old), which bpf-gcc evaluates to compile-time
> > >    offsets without emitting CO-RE field offset relocations (computing
> > >    offset 0 for struct rq___new.__lock). Use the 1-argument
> > >    bpf_core_field_offset(ptr->field) and bpf_core_field_exists(ptr->f=
ield)
> > >    forms via typed NULL pointers so bpf-gcc emits BTF CO-RE relocatio=
ns.
> > >
> > > 6. -fif-conversion, -fif-conversion2, -fssa-phiopt, -fschedule-insns,
> > >    and -fschedule-insns2 convert pointer NULL checks into branchless
> > >    (-ptr | ptr) >> 63 pointer ALU (rejected with "pointer |=3D pointe=
r
> > >    prohibited") or schedule non-trapping pointer offsets (such as
> > >    rq + lock_off in collect_lock_syms) ahead of their NULL or bounds
> > >    checks (rejected with "pointer arithmetic on ptr_or_null_
> > >    prohibited"). Disable those passes for bpf-gcc builds.
> >
> > It's annoying that we have to pass all these options to make it work.
> > Is there any hope in GCC to fix them all?  I think it's hard to say it'=
s
> > working.  Maybe we need to wait more until it's fixed..
>
> I agree it is annoying. We carry some flags for clang:
> https://web.git.kernel.org/pub/scm/linux/kernel/git/perf/perf-tools-next.=
git/tree/tools/perf/bpf_skel.mak?h=3Dperf-tools-next#n44
> ```
>   BPF_OPTIONS =3D -Wall -mcpu=3Dv3 -fno-stack-protector --target=3Dbpf
> -Wno-microsoft-anon-tag
> ```
> but it would be good if the GCC options could just be automatically
> implied by BPF being the target.

+bpf-gcc mailing list

Thanks,
Ian

> +Jiayuan and Ihor, perhaps they have thoughts as I see them
> contributing/acking similar fixes in tools/testing/selftests/bpf/.
>
> Thanks,
> Ian
>
>
>
> > Thanks,
> > Namhyung
> >
> > >
> > > Fixes: 63bdd143c589 ("perf build: Support building BPF skeletons with=
 bpf-gcc")
> > > Signed-off-by: Ian Rogers <irogers@google.com>
> > > ---
> > > Changes in v2:
> > > - Drop the redundant __builtin_preserve_field_info(data->mem_hops,
> > >   BPF_FIELD_EXISTS) check for both compilers instead of guarding it w=
ith
> > >   #ifdef __clang__, and document why in the commit message (Sashiko).
> > > - Drop the redundant barrier_var(rq) in collect_lock_syms(), already
> > >   handled by -fno-schedule-insns{,2} (Sashiko).
> > > - v1: https://lore.kernel.org/linux-perf-users/20261203221459.1567050=
-1-irogers@google.com/
> > >
> > >  tools/perf/bpf_skel.mak                       | 19 ++++++-
> > >  .../perf/util/bpf_skel/lock_contention.bpf.c  | 14 ++++--
> > >  tools/perf/util/bpf_skel/sample_filter.bpf.c  | 49 +++++++++++------=
--
> > >  3 files changed, 56 insertions(+), 26 deletions(-)
> > >
> > > diff --git a/tools/perf/bpf_skel.mak b/tools/perf/bpf_skel.mak
> > > index 7b7edf506509..400e84c4fd34 100644
> > > --- a/tools/perf/bpf_skel.mak
> > > +++ b/tools/perf/bpf_skel.mak
> > > @@ -32,7 +32,24 @@ ifeq ($(CONFIG_PERF_BPF_SKEL_BPF_GCC),y)
> > >    QUIET_BPF_CC =3D $(QUIET_BPF_GCC)
> > >    IS_LITTLE_ENDIAN :=3D $(shell $(CC) -dM -E - </dev/null | \
> > >                       grep 'define __BYTE_ORDER__ __ORDER_LITTLE_ENDI=
AN__')
> > > -  BPF_OPTIONS =3D -Wall -mcpu=3Dv3 -fno-ident -DBPF_NO_PRESERVE_ACCE=
SS_INDEX -Wno-attributes \
> > > +  # Disable GCC passes that emit BPF code rejected by libbpf or the =
verifier:
> > > +  # - -fno-ivopts: keep scalar loop counters instead of PTR_TO_MAP_V=
ALUE
> > > +  #   pointer-equality latches that is_branch_taken() cannot bound.
> > > +  # - -fno-ipa-sra -fno-partial-inlining: avoid .isra/.part subprogr=
am clones
> > > +  #   that omit .BTF.ext func_info records.
> > > +  # - -fno-tree-loop-im -fno-move-loop-invariants: keep CO-RE reloca=
tions
> > > +  #   inside bpf_core_field_exists() guards instead of hoisting them=
 into loop
> > > +  #   preheaders where libbpf poisons missing-field relocations.
> > > +  # - -fno-if-conversion -fno-if-conversion2 -fno-ssa-phiopt
> > > +  #   -fno-schedule-insns -fno-schedule-insns2: prevent converting p=
ointer
> > > +  #   NULL checks into branchless (-ptr | ptr) >> 63 pointer ALU or =
hoisting
> > > +  #   pointer arithmetic above NULL / bounds checks.
> > > +  BPF_OPTIONS =3D -Wall -mcpu=3Dv3 -fno-ident \
> > > +             -fno-ivopts -fno-ipa-sra -fno-partial-inlining \
> > > +             -fno-tree-loop-im -fno-move-loop-invariants \
> > > +             -fno-if-conversion -fno-if-conversion2 -fno-ssa-phiopt =
\
> > > +             -fno-schedule-insns -fno-schedule-insns2 \
> > > +             -DBPF_NO_PRESERVE_ACCESS_INDEX -Wno-attributes \
> > >               -D__TARGET_ARCH_$(SRCARCH) $(if $(IS_LITTLE_ENDIAN),-ml=
ittle-endian,-mbig-endian)
> > >    BPF_SYS_INCLUDES =3D $(call get_sys_includes,$(CC),)
> > >  else
> > > diff --git a/tools/perf/util/bpf_skel/lock_contention.bpf.c b/tools/p=
erf/util/bpf_skel/lock_contention.bpf.c
> > > index 0d9c6f55050e..03456e292f31 100644
> > > --- a/tools/perf/util/bpf_skel/lock_contention.bpf.c
> > > +++ b/tools/perf/util/bpf_skel/lock_contention.bpf.c
> > > @@ -925,12 +925,14 @@ struct rq___new {
> > >
> > >  static void collect_zone_lock(void)
> > >  {
> > > +     struct pglist_data *pgd_null =3D NULL;
> > > +     struct zone *zone_null =3D NULL;
> > >       __u64 nr_zones, zone_off;
> > >       __u64 lock_addr, lock_off;
> > >       __u32 lock_flag =3D LOCK_CLASS_ZONE_LOCK;
> > >
> > > -     zone_off =3D offsetof(struct pglist_data, node_zones);
> > > -     lock_off =3D offsetof(struct zone, lock);
> > > +     zone_off =3D bpf_core_field_offset(pgd_null->node_zones);
> > > +     lock_off =3D bpf_core_field_offset(zone_null->lock);
> > >
> > >       if (contig_page_data_addr) {
> > >               struct pglist_data *contig_page_data;
> > > @@ -979,13 +981,15 @@ static void collect_zone_lock(void)
> > >  SEC("raw_tp/bpf_test_finish")
> > >  int BPF_PROG(collect_lock_syms)
> > >  {
> > > +     struct rq___new *rq_new =3D NULL;
> > > +     struct rq___old *rq_old =3D NULL;
> > >       __u64 lock_addr, lock_off;
> > >       __u32 lock_flag;
> > >
> > > -     if (bpf_core_field_exists(struct rq___new, __lock))
> > > -             lock_off =3D offsetof(struct rq___new, __lock);
> > > +     if (bpf_core_field_exists(rq_new->__lock))
> > > +             lock_off =3D bpf_core_field_offset(rq_new->__lock);
> > >       else
> > > -             lock_off =3D offsetof(struct rq___old, lock);
> > > +             lock_off =3D bpf_core_field_offset(rq_old->lock);
> > >
> > >       for (int i =3D 0; i < MAX_CPUS; i++) {
> > >               struct rq *rq =3D bpf_per_cpu_ptr(&runqueues, i);
> > > diff --git a/tools/perf/util/bpf_skel/sample_filter.bpf.c b/tools/per=
f/util/bpf_skel/sample_filter.bpf.c
> > > index e5666d4c1722..cc77eb20503e 100644
> > > --- a/tools/perf/util/bpf_skel/sample_filter.bpf.c
> > > +++ b/tools/perf/util/bpf_skel/sample_filter.bpf.c
> > > @@ -124,14 +124,19 @@ static inline __u64 perf_get_sample(struct bpf_=
perf_event_data_kern *kctx,
> > >               return kctx->data->period;
> > >       case PBF_TERM_TRANSACTION:
> > >               return kctx->data->txn;
> > > -     case PBF_TERM_WEIGHT_STRUCT:
> > > +     case PBF_TERM_WEIGHT_STRUCT: {
> > > +             union perf_sample_weight weight =3D {
> > > +                     .full =3D kctx->data->weight.full,
> > > +             };
> > > +
> > >               if (entry->part =3D=3D 1)
> > > -                     return kctx->data->weight.var1_dw;
> > > +                     return weight.var1_dw;
> > >               if (entry->part =3D=3D 2)
> > > -                     return kctx->data->weight.var2_w;
> > > +                     return weight.var2_w;
> > >               if (entry->part =3D=3D 3)
> > > -                     return kctx->data->weight.var3_w;
> > > -             /* fall through */
> > > +                     return weight.var3_w;
> > > +             return weight.full;
> > > +     }
> > >       case PBF_TERM_WEIGHT:
> > >               return kctx->data->weight.full;
> > >       case PBF_TERM_PHYS_ADDR:
> > > @@ -142,35 +147,39 @@ static inline __u64 perf_get_sample(struct bpf_=
perf_event_data_kern *kctx,
> > >               return kctx->data->code_page_size;
> > >       case PBF_TERM_DATA_PAGE_SIZE:
> > >               return kctx->data->data_page_size;
> > > -     case PBF_TERM_DATA_SRC:
> > > +     case PBF_TERM_DATA_SRC: {
> > > +             union perf_mem_data_src src =3D {
> > > +                     .val =3D kctx->data->data_src.val,
> > > +             };
> > > +
> > >               if (entry->part =3D=3D 1)
> > > -                     return kctx->data->data_src.mem_op;
> > > +                     return src.mem_op;
> > >               if (entry->part =3D=3D 2)
> > > -                     return kctx->data->data_src.mem_lvl_num;
> > > +                     return src.mem_lvl_num;
> > >               if (entry->part =3D=3D 3) {
> > > -                     __u32 snoop =3D kctx->data->data_src.mem_snoop;
> > > -                     __u32 snoopx =3D kctx->data->data_src.mem_snoop=
x;
> > > +                     __u32 snoop =3D src.mem_snoop;
> > > +                     __u32 snoopx =3D src.mem_snoopx;
> > >
> > >                       return (snoopx << 5) | snoop;
> > >               }
> > >               if (entry->part =3D=3D 4)
> > > -                     return kctx->data->data_src.mem_remote;
> > > +                     return src.mem_remote;
> > >               if (entry->part =3D=3D 5)
> > > -                     return kctx->data->data_src.mem_lock;
> > > +                     return src.mem_lock;
> > >               if (entry->part =3D=3D 6)
> > > -                     return kctx->data->data_src.mem_dtlb;
> > > +                     return src.mem_dtlb;
> > >               if (entry->part =3D=3D 7)
> > > -                     return kctx->data->data_src.mem_blk;
> > > +                     return src.mem_blk;
> > >               if (entry->part =3D=3D 8) {
> > > -                     union perf_mem_data_src___new *data =3D (void *=
)&kctx->data->data_src;
> > > -
> > > -                     if (__builtin_preserve_field_info(data->mem_hop=
s, BPF_FIELD_EXISTS))
> > > -                             return data->mem_hops;
> > > +                     union perf_mem_data_src___new src_new =3D {
> > > +                             .val =3D src.val,
> > > +                     };
> > >
> > > -                     return 0;
> > > +                     return src_new.mem_hops;
> > >               }
> > >               /* return the whole word */
> > > -             return kctx->data->data_src.val;
> > > +             return src.val;
> > > +     }
> > >       case PBF_TERM_UID:
> > >               return bpf_get_current_uid_gid() & 0xFFFFFFFF;
> > >       case PBF_TERM_GID:
> > > --
> > > 2.56.1.915.g69d5ec7298-goog
> > >

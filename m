Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796486076;
	b=lqCawpiHawWSVnO/Z/VqeIa9k9lOPDxCv7x+MznJyszTnn4Zqab+KaZdDUT3j7btr3cr
	 pvEOkxS1U2BZCezAhvx194w58nk/qWEV+J5zlkX10GbQ9RypxvzvgK46A9LVRzH4xd5f+
	 YQ7XEFyngi7577M7xWTfXx+4ZP+TASu+ryG6MlWk2+wakPTBIkS7iRYlUHwKuYyqMfTc2
	 AzYyss30/mY2srStLVOrGil8T28o511jwXqE+vCBVEjWviQqppnAUNkA4dIfsSceMv0G/
	 XkFehLgjS18W6nErlQpX3vx61Y0zAV0NG/BVq4w2WShTmbzkXbv53oEnEIwql2jFRIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796486076;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LyqfUHXuRHygGJmN2QpifvbPRjSVjcRP5X0kdPtD8pA=;
	b=SfcoypcF+seNtvawrSewg3wab4HEFRX2lgYeLwY3xbl8h6P1yhkM8WDsO7DwSz103bPh
	 kYB5/XZGj6hR9LO1f9qBDprIsjmWmLDJ5M8TO2CJ1k+yb8C1WXTbcSPyzg06HCHoBYFmz
	 KgQ1DkDfPadHJSHowsbCeq3twl9JX25wBAegticbvaSrC+PXoOrL1EbC+OVNZ1ErqeHhq
	 4+RJ2N/F7OjOti1FwSSDqN9L4Lw7oezSRBr437ig8nIsZRoU38s4I6iLN40Vt5ajNUOuE
	 jIw5saWD+mjyRTCHVEV4zJchg9EIf1dKQEn7jTnhCf+bDcH/7/JIQ+32Gd3JW6BsGfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="hoAI/bl3";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52FE2606A322
	for <linux-perf-users@vger.kernel.org>; Sat,  5 Dec 2026 15:54:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52FE2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hoAI/bl3
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55c7445cf85so123581cf.1
        for <linux-perf-users@vger.kernel.org>; Sat, 05 Dec 2026 07:54:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796486074; cv=none;
        d=google.com; s=arc-20260327;
        b=pXFwCHw1TJLCkGwOJm5jDFrI/zCI9Aea+ohZdIFV11E3E+pO019SqIdMCa9Ya82/LV
         kGMAwBGCSm9LGtqgCvYs1wTHpS5/5nHmCrpElPL70ciIW0ShZP2G6O1MSiBUG/CrvNg2
         /Y/x0IJqXeQ6UF7mFu6YuVSSxA41bT8d/JHGWEL67gvCPddEYvX0JmJzhmt730kuFRrQ
         bxWedm+S4KMW4qJcXXxS5eXYioiyxQbw0/LvBRtso640spMvQv1hmHWYLDEVlkgvXciB
         8y+n2IS1+FCcDg1f0TlXKO6mN3RktHmhMmo/++O3yoirydHHustyTx9YcbE8EQ2uaMcQ
         PXPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LyqfUHXuRHygGJmN2QpifvbPRjSVjcRP5X0kdPtD8pA=;
        fh=cDsLEp/XtpZ2l54/hKaUBejhEtAoubydJXMxHNwzuF4=;
        b=i8Y4pZ0yUgATFM4NWCW2gr1aSbs+6o2nHtGiDswW9nGja4qHex7/jqU6DASS7u0IUG
         I4D8w7WscJ6ckZhUi+Tce8eKQh+DmO3dRhaDPVdWd/CjtseDOy97JUraGwpRUtI5VGqy
         64g6aLATFtUudwoEE2r4SJF899lCZ4JMKC5vphPXP56tlhSqXXaG/wYPzF7rviNH4WvF
         1m3RqaIdt0rsWbV4TPNKtiXmTV6xHyLtq6Xy19Q8f0/6/OP3Ag7Mg/pEEaoxh6ZEvt0b
         4beUeB9auagrnjlg10XlPN6dELIwxEV+XvJABf1VM0eq+hW6RBYCWgfEfP6ibIWhdnX3
         7ypQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796486074; x=1797090874; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LyqfUHXuRHygGJmN2QpifvbPRjSVjcRP5X0kdPtD8pA=;
        b=hoAI/bl30CtioTexSed+7A9GWXzOIPMqyO+wJlA18ChKqRzDR585Nva6YavXdtgNtV
         SpwQRY5tlNNKL+13prfSj0oBo3IHijvfnMpgyBBS3hyfv3QPNHvkHX5lCH+nYttOV4mv
         R8j7PN0UPXoIgd3NVPLQH4fTquEveKnJIWnWAmKUUlnnYCculQUus3iLy8ri98jr0sya
         H10UVgkyVmiK0wh5+fN8VgoyswR9avu+quNj+YHnFW8HIalh+eakqO8cFq4C0JYQEUBu
         agIuJO1Qnht3QC8AjSGA8kraGsm+HiNy9kmxfVW80O2XkJVG6JLR2eQp5CO1UKhPB57F
         5Oxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796486074; x=1797090874;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LyqfUHXuRHygGJmN2QpifvbPRjSVjcRP5X0kdPtD8pA=;
        b=ki0R5ow4QPQR6aRp9myXxZmMKelVNsja0gos9GsbrtiHm+FNeASrb3Gtk08kzrXPWz
         Vf1e3lrb9qcmzVkE/4Bilgh5jUEDtc0DFd9lNcBqakrkd3dfyMxzESYAKdQh9nmOe9Vi
         4C1pinhzMgC0jTsxtijcpV0rws/ZUjYEVoFsx2HQrUhGSVEC5589B/KhABwUa033hQQP
         1ILsR7BshEmGOITm+ckBjrpPgPFw5Y/tIwkychnjinaGvt+rk3ILZ4H3yefMTZYKgGyH
         rqDVTN2IzF11nNlc4uLND+0F5PBhCyEtrm3bXdBAViGn0BFvalVcT9UCn8NhgGvj0Rgm
         l5hg==
X-Forwarded-Encrypted: i=1; AL+hErGrBiS3osfNlCvD9HBi5CwP4TsViSfpXdK/WxdQzl2ZwYJslum4G2v5NpdQlqJUgze2P5w9LXVBYkz5RPgquuqJ@vger.kernel.org
X-Gm-Message-State: APuU4Z/K/NP9g654o/LigJYdxtIinDTZNsg+/HruRIgWTqCSWdM6Jd9P
	Kcxcju14YDlOT5Vj76zYq7Y3F8NRxKPJz/zlQy72CbEcJbPpPgIJN6bystIEC+9GuvxwU6Y7rOB
	302uco7z5G6Sfz43Q1jUsfkTtbpmvoNE9MztVLRLv
X-Gm-Gg: AZFdTZc7CmUNambL9TsKzwfQNguNXGuizv4zexZA8jwEdxkC4gQVNQ1LelyDV7o2XRI
	lx2snuUDDplUlSryFzB1Leaf4xM7a7uR8DOHkX+6Jd7c4YoyEdS/OwTx8HPjxLMyYqm80c1SxMQ
	NQQbzLlrKoJkGotTildZynNcwtEDwsBIlllbnFBIy590x1hU5rzZMuovXug+4mjAL6eSM2k9mLT
	VS75HCMmRWeB1gmG0KZbhe7wZ8iSlOQwRl7HWsw+0atfBlQfqUqriuPgUn+ASfhTziQZ8OQ0/Ka
	8TPaWszJ1AtdBBENcXZZ37JuzXKMF4dQyiQ/SeQj8f4Qc3QRiRk3dGOoDo5oXBL9MIhfQvJ8alL
	vy8Ojhd2TQoCOzfFNVLTtF+4c+6dUBzI5jkrviaZl2cUwQLlAIttg91BaZg==
X-Received: by 2002:a05:622a:2303:b0:52f:9ed4:8d76 with SMTP id
 d75a77b69052e-55e4874dd00mr6080481cf.14.1796486073596; Sat, 05 Dec 2026
 07:54:33 -0800 (PST)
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
In-Reply-To: <axO9dKDMajQkON36@google.com>
From: Ian Rogers <irogers@google.com>
Date: Sat, 5 Dec 2026 07:54:22 -0800
X-Gm-Features: Aa3M54og1jXNb3PAgpCQsDjhBVf07lZmm7mszHCF_NZLzFN-7bhfWs791MtehNk
Message-ID: <CAP-5=fWcuZdEsWJX4=kxqA-7j+NyaOMMK05QTn6dZFvmrM9UQg@mail.gmail.com>
Subject: Re: [PATCH v2] perf build: Fix bpf-gcc skeleton codegen and CO-RE relocations
To: Namhyung Kim <namhyung@kernel.org>, Jiayuan Chen <jiayuan.chen@linux.dev>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 11:29=E2=80=AFPM Namhyung Kim <namhyung@kernel.org> =
wrote:
>
> On Thu, Dec 03, 2026 at 05:16:19PM -0800, Ian Rogers wrote:
> > When building perf with CC=3Dgcc and bpf-gcc installed, commit
> > 63bdd143c589 ("perf build: Support building BPF skeletons with bpf-gcc"=
)
> > selects bpf-gcc -O2 by default for tools/perf BPF skeletons. Several
> > BPF skeletons compile with bpf-gcc -O2 yet fail at runtime during
> > libbpf relocation or kernel BPF verification:
> >
> > 1. -fivopts strength-reduces bounded array loops over BPF map values
> >    (such as bperf_cgroup.bpf.c) into PTR_TO_MAP_VALUE !=3D PTR_TO_MAP_V=
ALUE
> >    end-pointer comparisons. In kernel/bpf/verifier.c, is_branch_taken()
> >    returns unknown for non-packet pointer comparisons, causing the
> >    verifier to explore one iteration past the map value end and reject
> >    the program with -EACCES. Pass -fno-ivopts so bpf-gcc preserves
> >    scalar loop induction variables.
> >
> > 2. -fipa-sra and -fpartial-inlining outline cold tails of static BPF
> >    functions into .isra/.part subprogram clones (such as
> >    task_traced.part.0 in augmented_raw_syscalls.bpf.c and do_exit.part.=
0
> >    in syscall_summary.bpf.c) without .BTF.ext func_info entries, causin=
g
> >    libbpf call relocation to fail with -ENOENT. Pass -fno-ipa-sra and
> >    -fno-partial-inlining.
> >
> > 3. -ftree-loop-im and -fmove-loop-invariants treat CO-RE LDIMM64
> >    relocation builtins as pure loop-invariant constants and hoist them
> >    out of bpf_core_field_exists() conditional blocks into enclosing loo=
p
> >    preheaders (such as cgrp_old->ancestor_ids in bperf_cgroup.bpf.c).
> >    When the guarded field is absent on the running kernel, libbpf
> >    poisons the hoisted LDIMM64 with call 195896080 on an unconditionall=
y
> >    reachable path. Pass -fno-tree-loop-im and -fno-move-loop-invariants=
.
> >
> > 4. In sample_filter.bpf.c, accessing members inside the anonymous inner
> >    structs of union perf_sample_weight and union perf_mem_data_src
> >    through preserve_access_index kctx->data causes bpf-gcc to emit CO-R=
E
> >    relocations rooted at anonymous struct types, which libbpf rejects
> >    with -EINVAL. Read the named union words (.full and .val) into local
> >    union variables before extracting the subfields, and drop the
> >    redundant __builtin_preserve_field_info(data->mem_hops,
> >    BPF_FIELD_EXISTS) check (mem_hops landed in v5.16, whereas
> >    perf_sample_filter() already requires data->sample_flags from v6.1
> >    and bpf_cast_to_kern_ctx() from v6.2).
> >
> > 5. In lock_contention.bpf.c, collect_zone_lock() and collect_lock_syms(=
)
> >    use C offsetof() on preserve_access_index structs (pglist_data, zone=
,
> >    rq___new, and rq___old), which bpf-gcc evaluates to compile-time
> >    offsets without emitting CO-RE field offset relocations (computing
> >    offset 0 for struct rq___new.__lock). Use the 1-argument
> >    bpf_core_field_offset(ptr->field) and bpf_core_field_exists(ptr->fie=
ld)
> >    forms via typed NULL pointers so bpf-gcc emits BTF CO-RE relocations=
.
> >
> > 6. -fif-conversion, -fif-conversion2, -fssa-phiopt, -fschedule-insns,
> >    and -fschedule-insns2 convert pointer NULL checks into branchless
> >    (-ptr | ptr) >> 63 pointer ALU (rejected with "pointer |=3D pointer
> >    prohibited") or schedule non-trapping pointer offsets (such as
> >    rq + lock_off in collect_lock_syms) ahead of their NULL or bounds
> >    checks (rejected with "pointer arithmetic on ptr_or_null_
> >    prohibited"). Disable those passes for bpf-gcc builds.
>
> It's annoying that we have to pass all these options to make it work.
> Is there any hope in GCC to fix them all?  I think it's hard to say it's
> working.  Maybe we need to wait more until it's fixed..

I agree it is annoying. We carry some flags for clang:
https://web.git.kernel.org/pub/scm/linux/kernel/git/perf/perf-tools-next.gi=
t/tree/tools/perf/bpf_skel.mak?h=3Dperf-tools-next#n44
```
  BPF_OPTIONS =3D -Wall -mcpu=3Dv3 -fno-stack-protector --target=3Dbpf
-Wno-microsoft-anon-tag
```
but it would be good if the GCC options could just be automatically
implied by BPF being the target.

+Jiayuan and Ihor, perhaps they have thoughts as I see them
contributing/acking similar fixes in tools/testing/selftests/bpf/.

Thanks,
Ian



> Thanks,
> Namhyung
>
> >
> > Fixes: 63bdd143c589 ("perf build: Support building BPF skeletons with b=
pf-gcc")
> > Signed-off-by: Ian Rogers <irogers@google.com>
> > ---
> > Changes in v2:
> > - Drop the redundant __builtin_preserve_field_info(data->mem_hops,
> >   BPF_FIELD_EXISTS) check for both compilers instead of guarding it wit=
h
> >   #ifdef __clang__, and document why in the commit message (Sashiko).
> > - Drop the redundant barrier_var(rq) in collect_lock_syms(), already
> >   handled by -fno-schedule-insns{,2} (Sashiko).
> > - v1: https://lore.kernel.org/linux-perf-users/20261203221459.1567050-1=
-irogers@google.com/
> >
> >  tools/perf/bpf_skel.mak                       | 19 ++++++-
> >  .../perf/util/bpf_skel/lock_contention.bpf.c  | 14 ++++--
> >  tools/perf/util/bpf_skel/sample_filter.bpf.c  | 49 +++++++++++--------
> >  3 files changed, 56 insertions(+), 26 deletions(-)
> >
> > diff --git a/tools/perf/bpf_skel.mak b/tools/perf/bpf_skel.mak
> > index 7b7edf506509..400e84c4fd34 100644
> > --- a/tools/perf/bpf_skel.mak
> > +++ b/tools/perf/bpf_skel.mak
> > @@ -32,7 +32,24 @@ ifeq ($(CONFIG_PERF_BPF_SKEL_BPF_GCC),y)
> >    QUIET_BPF_CC =3D $(QUIET_BPF_GCC)
> >    IS_LITTLE_ENDIAN :=3D $(shell $(CC) -dM -E - </dev/null | \
> >                       grep 'define __BYTE_ORDER__ __ORDER_LITTLE_ENDIAN=
__')
> > -  BPF_OPTIONS =3D -Wall -mcpu=3Dv3 -fno-ident -DBPF_NO_PRESERVE_ACCESS=
_INDEX -Wno-attributes \
> > +  # Disable GCC passes that emit BPF code rejected by libbpf or the ve=
rifier:
> > +  # - -fno-ivopts: keep scalar loop counters instead of PTR_TO_MAP_VAL=
UE
> > +  #   pointer-equality latches that is_branch_taken() cannot bound.
> > +  # - -fno-ipa-sra -fno-partial-inlining: avoid .isra/.part subprogram=
 clones
> > +  #   that omit .BTF.ext func_info records.
> > +  # - -fno-tree-loop-im -fno-move-loop-invariants: keep CO-RE relocati=
ons
> > +  #   inside bpf_core_field_exists() guards instead of hoisting them i=
nto loop
> > +  #   preheaders where libbpf poisons missing-field relocations.
> > +  # - -fno-if-conversion -fno-if-conversion2 -fno-ssa-phiopt
> > +  #   -fno-schedule-insns -fno-schedule-insns2: prevent converting poi=
nter
> > +  #   NULL checks into branchless (-ptr | ptr) >> 63 pointer ALU or ho=
isting
> > +  #   pointer arithmetic above NULL / bounds checks.
> > +  BPF_OPTIONS =3D -Wall -mcpu=3Dv3 -fno-ident \
> > +             -fno-ivopts -fno-ipa-sra -fno-partial-inlining \
> > +             -fno-tree-loop-im -fno-move-loop-invariants \
> > +             -fno-if-conversion -fno-if-conversion2 -fno-ssa-phiopt \
> > +             -fno-schedule-insns -fno-schedule-insns2 \
> > +             -DBPF_NO_PRESERVE_ACCESS_INDEX -Wno-attributes \
> >               -D__TARGET_ARCH_$(SRCARCH) $(if $(IS_LITTLE_ENDIAN),-mlit=
tle-endian,-mbig-endian)
> >    BPF_SYS_INCLUDES =3D $(call get_sys_includes,$(CC),)
> >  else
> > diff --git a/tools/perf/util/bpf_skel/lock_contention.bpf.c b/tools/per=
f/util/bpf_skel/lock_contention.bpf.c
> > index 0d9c6f55050e..03456e292f31 100644
> > --- a/tools/perf/util/bpf_skel/lock_contention.bpf.c
> > +++ b/tools/perf/util/bpf_skel/lock_contention.bpf.c
> > @@ -925,12 +925,14 @@ struct rq___new {
> >
> >  static void collect_zone_lock(void)
> >  {
> > +     struct pglist_data *pgd_null =3D NULL;
> > +     struct zone *zone_null =3D NULL;
> >       __u64 nr_zones, zone_off;
> >       __u64 lock_addr, lock_off;
> >       __u32 lock_flag =3D LOCK_CLASS_ZONE_LOCK;
> >
> > -     zone_off =3D offsetof(struct pglist_data, node_zones);
> > -     lock_off =3D offsetof(struct zone, lock);
> > +     zone_off =3D bpf_core_field_offset(pgd_null->node_zones);
> > +     lock_off =3D bpf_core_field_offset(zone_null->lock);
> >
> >       if (contig_page_data_addr) {
> >               struct pglist_data *contig_page_data;
> > @@ -979,13 +981,15 @@ static void collect_zone_lock(void)
> >  SEC("raw_tp/bpf_test_finish")
> >  int BPF_PROG(collect_lock_syms)
> >  {
> > +     struct rq___new *rq_new =3D NULL;
> > +     struct rq___old *rq_old =3D NULL;
> >       __u64 lock_addr, lock_off;
> >       __u32 lock_flag;
> >
> > -     if (bpf_core_field_exists(struct rq___new, __lock))
> > -             lock_off =3D offsetof(struct rq___new, __lock);
> > +     if (bpf_core_field_exists(rq_new->__lock))
> > +             lock_off =3D bpf_core_field_offset(rq_new->__lock);
> >       else
> > -             lock_off =3D offsetof(struct rq___old, lock);
> > +             lock_off =3D bpf_core_field_offset(rq_old->lock);
> >
> >       for (int i =3D 0; i < MAX_CPUS; i++) {
> >               struct rq *rq =3D bpf_per_cpu_ptr(&runqueues, i);
> > diff --git a/tools/perf/util/bpf_skel/sample_filter.bpf.c b/tools/perf/=
util/bpf_skel/sample_filter.bpf.c
> > index e5666d4c1722..cc77eb20503e 100644
> > --- a/tools/perf/util/bpf_skel/sample_filter.bpf.c
> > +++ b/tools/perf/util/bpf_skel/sample_filter.bpf.c
> > @@ -124,14 +124,19 @@ static inline __u64 perf_get_sample(struct bpf_pe=
rf_event_data_kern *kctx,
> >               return kctx->data->period;
> >       case PBF_TERM_TRANSACTION:
> >               return kctx->data->txn;
> > -     case PBF_TERM_WEIGHT_STRUCT:
> > +     case PBF_TERM_WEIGHT_STRUCT: {
> > +             union perf_sample_weight weight =3D {
> > +                     .full =3D kctx->data->weight.full,
> > +             };
> > +
> >               if (entry->part =3D=3D 1)
> > -                     return kctx->data->weight.var1_dw;
> > +                     return weight.var1_dw;
> >               if (entry->part =3D=3D 2)
> > -                     return kctx->data->weight.var2_w;
> > +                     return weight.var2_w;
> >               if (entry->part =3D=3D 3)
> > -                     return kctx->data->weight.var3_w;
> > -             /* fall through */
> > +                     return weight.var3_w;
> > +             return weight.full;
> > +     }
> >       case PBF_TERM_WEIGHT:
> >               return kctx->data->weight.full;
> >       case PBF_TERM_PHYS_ADDR:
> > @@ -142,35 +147,39 @@ static inline __u64 perf_get_sample(struct bpf_pe=
rf_event_data_kern *kctx,
> >               return kctx->data->code_page_size;
> >       case PBF_TERM_DATA_PAGE_SIZE:
> >               return kctx->data->data_page_size;
> > -     case PBF_TERM_DATA_SRC:
> > +     case PBF_TERM_DATA_SRC: {
> > +             union perf_mem_data_src src =3D {
> > +                     .val =3D kctx->data->data_src.val,
> > +             };
> > +
> >               if (entry->part =3D=3D 1)
> > -                     return kctx->data->data_src.mem_op;
> > +                     return src.mem_op;
> >               if (entry->part =3D=3D 2)
> > -                     return kctx->data->data_src.mem_lvl_num;
> > +                     return src.mem_lvl_num;
> >               if (entry->part =3D=3D 3) {
> > -                     __u32 snoop =3D kctx->data->data_src.mem_snoop;
> > -                     __u32 snoopx =3D kctx->data->data_src.mem_snoopx;
> > +                     __u32 snoop =3D src.mem_snoop;
> > +                     __u32 snoopx =3D src.mem_snoopx;
> >
> >                       return (snoopx << 5) | snoop;
> >               }
> >               if (entry->part =3D=3D 4)
> > -                     return kctx->data->data_src.mem_remote;
> > +                     return src.mem_remote;
> >               if (entry->part =3D=3D 5)
> > -                     return kctx->data->data_src.mem_lock;
> > +                     return src.mem_lock;
> >               if (entry->part =3D=3D 6)
> > -                     return kctx->data->data_src.mem_dtlb;
> > +                     return src.mem_dtlb;
> >               if (entry->part =3D=3D 7)
> > -                     return kctx->data->data_src.mem_blk;
> > +                     return src.mem_blk;
> >               if (entry->part =3D=3D 8) {
> > -                     union perf_mem_data_src___new *data =3D (void *)&=
kctx->data->data_src;
> > -
> > -                     if (__builtin_preserve_field_info(data->mem_hops,=
 BPF_FIELD_EXISTS))
> > -                             return data->mem_hops;
> > +                     union perf_mem_data_src___new src_new =3D {
> > +                             .val =3D src.val,
> > +                     };
> >
> > -                     return 0;
> > +                     return src_new.mem_hops;
> >               }
> >               /* return the whole word */
> > -             return kctx->data->data_src.val;
> > +             return src.val;
> > +     }
> >       case PBF_TERM_UID:
> >               return bpf_get_current_uid_gid() & 0xFFFFFFFF;
> >       case PBF_TERM_GID:
> > --
> > 2.56.1.915.g69d5ec7298-goog
> >

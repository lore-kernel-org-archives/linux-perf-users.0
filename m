Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795999081;
	b=j32uNWyEor5B4fZA3FYfTV9yb86tIxrHw3UIDxxhWZTkkDEz4BEKuwHw7bC6SRwPHiEI
	 fZWDd6ne2hX3LnOeDrONVNLgxADPm0sWJPFJQSze4oQHseQeW80g+WDrMk3jfMF/kKOT7
	 zjGVvnuzlomUw7z7R7GwX9wi6l2JDauQ/tKy4LrARm0EquVQzIIv3Vge40ENxBj9ix6dt
	 vMDHgEaBb7z4Wq6oE+6jocw9wsswj2Gudt9yzni6KX1Xq03AfbdhIiep8ETadP81cnpUA
	 J3Ni/iFKGWnGxW1Ucs77fIYpmaVOECRrzMD1EsQkfm7JLoV+GzEnVc1Fjcym31+k+Qg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795999081;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GkFCHOzilOw75ofQUiMpw8ZrDnkT2l6BLOEFpfC0cU0=;
	b=zlqtKHDS3ZdRVQknAOMsEmfXmd5/QugRViKH3PO9wwqGGwCM3tWBb2iMC5bnaQyRoPbZ
	 05ox/gJC9e2K00laechJlgqkNNuoQ/XC2RsbKHOUj3+RMr0nV7K+5oTQuxAOdep7583IM
	 UsOP4fZ9ZET8ceLTUI3DzvjTieZMe/hShsIu9IuLk+d0sTlM3YFZn0YBsLeA9REKv1cOn
	 oMKSFs8gTEU0n25C4LQD6aqlsUwksetaMqDedirUzXN7IBtkAy8gy98qH//qYdoqIyv9s
	 GsfYyTrbfnZfbQxj2z4RvNHgBIknMS5l12pBKgZ/pB1mMxJMLIqrrX8oB/I8t5uwMCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CGvizKlS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EFB3606A31C
	for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 00:38:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EFB3606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CGvizKlS
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55be673e029so2162411cf.1
        for <linux-perf-users@vger.kernel.org>; Sun, 29 Nov 2026 16:38:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795999080; cv=none;
        d=google.com; s=arc-20260327;
        b=A7dHWbbh9bd0WQP+jmJa6zwtdeLu7Gg5aGOzob7GbQzThrG6OWihrAvi0bCWSufucZ
         N+MIc3u2TTj26aECecUnqZzuz7ZNuP2JYmdhkfvaKoudHnsmbs1hfrgGvGbuHKBNjT1f
         B6Gm1/Xqp54jhzXg8DuWT5qtSKCBIBWQyZflRh2HggZeCWqXevGUvEajzONh9njsIJfH
         Lz/sSxyxOMuuVFN1VyOUN3NSKlQhzBA+IoL5ZqxXO0/NWj+HN5RrKrIuVAEkJOS5Uw+X
         FTyJEhVurf46dLjMq1f2hsZQhaFzhbFIU9UNyoMa2yD+W0yJZh2kFMEP4V/SCkA8DRWr
         7dxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GkFCHOzilOw75ofQUiMpw8ZrDnkT2l6BLOEFpfC0cU0=;
        fh=7A78AYjp/atIurklWrSUhosd9BfBCxPHBG4hvWp4wTw=;
        b=k8git9kvANbeU7b+902jEZaU+cnZKqCAN+l8wmxNyJuzryYl4mY2dA8cd/iQYvt2Cw
         P/Nyl40gLzA/W/elONqStl/B/7jkUCDKrQY8gwQfYI6M1V1/lVPPVNBRONNEYkcuPWa9
         pPlZe6QT/NV/PwZO2JI1MYkFQOodv3x5yxt6Z1fiRGGkp7lfTK+X5QsQ/ulIU+nRCyHl
         4bydVJcgHvU+MsjhuuwEzQ8jpnKAJFqrDC4Mj0YIZneknytE8+B7uX+Bjgsg5aXnhoT2
         r3yr5+oS8dfkuoz3bs/rKS/SOZOpwuim3h5uBp2WC4X39TRYQC/YHUP92eoJueMiW+bJ
         +28A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1795999080; x=1796603880; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GkFCHOzilOw75ofQUiMpw8ZrDnkT2l6BLOEFpfC0cU0=;
        b=CGvizKlSD2iGBxVRpBzbFCogyHuG/bIyk+0Co2gX312S8qCLuC34/IdZSR79kMSRUT
         b1U4xuEJQBHNTTRnCqTm4CxvfVVMy7+wIkDXBZBgir2GeSLF2A78icGJ3cX3iZbRKH1Z
         yG76V0GmBo02N75ggYuw3wVj7NDxnV+4JPgJL00QFbCNDh+8iGm45LTNnBUnmZ2xZnLZ
         jCQCZ0IO9QuaESF4ZTpHux9JWD3n91cZDr/319CgkC7hHF2Kam4C7lZGC5tBeqjs/U8K
         YxhpVqbVVmcpNckToPcaA84J/jKJqlDdznPWHiHJ1BKaDPUz5pDjm8HHa/sHfhUMq0gm
         Punw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795999080; x=1796603880;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GkFCHOzilOw75ofQUiMpw8ZrDnkT2l6BLOEFpfC0cU0=;
        b=wJ7BY8zjuJ9oaLnfAn+HR1TisfvHowHHU2F3ysnD7Zo5Kyl2aMIANkG/ycfic5nq1L
         j2EI5SIgZ545KRLSwH+0V2yhffGho2gxLyo89OdFPoqbodMWiuqj16Vxo06wLRBcxuxQ
         Qyp7XZ5VTqZOFdlQ1n5G4CRbMq9UYyPtMkc1PwW4JFJis7pZu4tOC7e2w+vR+IuHVil/
         /+6GHrCc+L4b5clKBwltE8y1dFnXEUAclViUbsKmF0yVoRHNBP7mhKxb3miY3dQbyJat
         WBBllY+xtLVmBHowOeQbSGi0PpKNPOkWfhuFdMR/qxW9+4UA6hAGtklDAXcu803DmqQX
         oenA==
X-Forwarded-Encrypted: i=1; AL+hErFxX7F1AD7iukunRHgxpWREObj1vFPK3WGSFpd+0UbKrxRUpEgl+Q5A4ZIaNRURdm5ebQUzKxTwKvzKQB16GSoa@vger.kernel.org
X-Gm-Message-State: APuU4Z8Ig1bOXkBxne5BuMsLVqV8oDMdd+4TaJtEZTYM8sj0fdBrL3gv
	0zJHGMg2F9/7Z3BcWpGwcXmzi/8C9rmrtQfivaRQlERT5R3/qd3Vmmt4op1TbvKDqjYvOVVWP8i
	uw7XdD3Q/KzKnp193MG3RhZZYUdW8xl+H8ya/qRClENIXLoPhYqUkkOxka/M=
X-Gm-Gg: AZFdTZdpNi/mzrChsv6dbBGYSvEY6AXaM6NZPDwSqAO5Gjj8iXiz2l9AAWnt4qUAW75
	8TrfTbax2qZs1ivZz6GN+9GKBe+e9nxof0Fdzl5PT2AauViHzhOFJVMe4CYrWdp1hwTXA2wtSbS
	qEz8JEvwDUbUPaX+i+LUHAw/MQXtoBor6xAvvtP+nWVRijU9mMXYaMvjSbVBtQLHcWvwWaDWrS2
	0ClbprqkodApOmOdlHzjZWYCQ8t8iL+hlVRzFx+tpZf4/M07uocEfR2AtzUvXp72xnfrVhxW6e5
	3Y7yqH6Afz0Ko3jUqJr68xN9iqRy7nftnDU4W2eHjCPY5enloN/vWbM1JLWMzsC5wn9kdNc+6AL
	cgOOR0wQihwWMr3s9dNfQrPFRTZBhFQ6yw0oe
X-Received: by 2002:ac8:5cd5:0:b0:55b:d494:187f with SMTP id
 d75a77b69052e-55d881708admr135757001cf.5.1795999079768; Sun, 29 Nov 2026
 16:37:59 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261116070038.2968725-1-irogers@google.com> <CAP-5=fU9C5BTqgHXLvXMzo90a2+LA6PmXbvUkXsrjJ2A_mMyWg@mail.gmail.com>
 <A5B66C3D-C42E-4C9F-9C57-B71941F55A40@linux.ibm.com>
In-Reply-To: <A5B66C3D-C42E-4C9F-9C57-B71941F55A40@linux.ibm.com>
From: Ian Rogers <irogers@google.com>
Date: Sun, 29 Nov 2026 16:37:48 -0800
X-Gm-Features: Aa3M54rRjLmUDYIJ84FgB8HBzwpXvkZGFiNiiFzQwcAMXg5hvqLOAbBichcSExE
Message-ID: <CAP-5=fX-0XGXDfQiDjz_ngibPUwPgQkm4wtJZwsT8Oirzv=7Ag@mail.gmail.com>
Subject: Re: [PATCH v2 00/10] perf jevents: Block-indexed string compression
 and default JEVENTS_ARCH=all
To: Athira Rajeev <atrajeev@linux.ibm.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 25, 2026 at 9:41=E2=80=AFAM Athira Rajeev <atrajeev@linux.ibm.c=
om> wrote:
>
> > On 25 Nov 2026, at 3:22=E2=80=AFAM, Ian Rogers <irogers@google.com> wro=
te:
> >
> > On Sun, Nov 15, 2026 at 11:00=E2=80=AFPM Ian Rogers <irogers@google.com=
> wrote:
> >>
> >> Compiled-in PMU event and metric tables (pmu-events-in.o) currently
> >> store ~6.9 MiB of uncompressed string data in .rodata on x86 alone,
> >> causing JEVENTS_ARCH to default to $(SRCARCH) rather than all and
> >> preventing out-of-the-box cross-architecture perf.data event/metric
> >> resolution unless explicitly built with JEVENTS_ARCH=3Dall.
> >>
> >> Compressing big_c_string as a single whole-table stream would force pe=
rf
> >> to allocate and decompress megabytes of unused CPU models' strings on
> >> startup just to resolve a single event, whereas compressing individual
> >> short strings suffers from poor compression ratios and per-string
> >> framing overhead.
> >>
> >> Instead, this series introduces "block-indexed string compression":
> >> sorted, suffix-folded event and metric byte records are packed into
> >> ~8 KiB blocks without splitting records across block boundaries, each
> >> block is compressed independently (sharing a single preset or trained
> >> dictionary across blocks so ~8 KiB blocks retain high compression
> >> ratios), and every uint32_t string offset is encoded as
> >> (block_id << 16) | sub_offset. An ~8 KiB target block size sits at the
> >> knee of the compression vs. random-access curve (smaller 1-4 KiB block=
s
> >> pay 22-128% more .rodata for per-block entropy headers and index
> >> entries, while larger 16-64 KiB blocks yield <15% extra savings at 2-8=
x
> >> higher decompression and page-fault cost per binary-search probe). At
> >> runtime, pmu_events__get_string() uses a lock-free atomic block pointe=
r
> >> cache to decompress only the touched ~8 KiB blocks on demand, leaving
> >> untouched CPU models' and non-host architectures' blocks compressed in
> >> .rodata at zero runtime CPU or heap cost.
> >>
> >> The series starts with a standalone BigCString raw-byte fix for
> >> describe_metricgroup() binary-search ordering, prepares the string and
> >> PMU table layout, adds the zlib, lzma, and zstd block compression
> >> backends, and switches the default JEVENTS_ARCH to all:
> >>
> >> - Bug fix, string layout, and hot-path isolation (Patches 1-4):
> >>  - Patch 1 stores raw NUL-delimited UTF-8 bytes in BigCString instead
> >>    of C-escaped strings, fixing suffix folding and describe_metricgrou=
p()
> >>    binary-search ordering on prefix-overlapping names (such as "Bad" v=
s
> >>    "BadSpec"; Fixes: 66c6e0c10027) without changing empty-pmu-events.c
> >>    so it can be cherry-picked standalone.
> >>  - Patch 2 partitions non-folded BigCString event strings before metri=
c
> >>    strings and sorts entries lexicographically by their raw UTF-8 byte
> >>    sequence within each partition so identically prefixed event names,
> >>    encodings, descriptions, and metric expressions cluster into
> >>    adjacent ~8 KiB blocks, improving block compression ratios by
> >>    ~20-23%.
> >>  - Patch 3 stores PMU names directly as const char *pmu_name string
> >>    literals in struct pmu_table_entry (only 68 unique PMU names / 536 =
B
> >>    across ~443 rows across all architectures, already in .data.rel.ro)
> >>    so the compiler/linker merge them in .rodata.str1.1 and hot PMU
> >>    wildcard scans never touch big_c_string or trigger block
> >>    decompression.
> >>  - Patch 4 encapsulates big_c_string offset lookups behind
> >>    pmu_events__get_string(uint32_t offset) across pmu-events.c and
> >>    pmu-events-string.c.
> >> - On-demand block decompression backends (Patches 5-8):
> >>  - Patch 5 packs big_c_string into ~8 KiB record-aligned blocks indexe=
d
> >>    by (block_id << 16) | sub_offset, adds lock-free thread-safe atomic
> >>    per-block decompression on demand, and adds --compress=3Dzlib using
> >>    raw Deflate with a <=3D 32 KiB preset dictionary.
> >>  - Patch 6 adds --compress=3Dlzma using raw LZMA2 per block with a 64 =
KiB
> >>    dictionary window.
> >>  - Patch 7 adds --compress=3Dzstd using ZSTD_decompress_usingDDict() p=
er
> >>    block with a once-digested shared 64 KiB ZSTD_DDict (~26% smaller
> >>    .rodata than dictionary-free ~8 KiB zstd blocks).
> >>  - Patch 8 wires JEVENTS_COMPRESS into Makefile.perf and
> >>    pmu-events/Build, preferring zstd, then zlib, then lzma, and fallin=
g
> >>    back to none.
> >> - Testing and JEVENTS_ARCH=3Dall default (Patches 9-10):
> >>  - Patch 9 adds prefix-overlapping metricgroups.json test coverage and
> >>    an 8-thread concurrent event/metric/metricgroup stress test in
> >>    perf test pmu-events.
> >>  - Patch 10 switches the default JEVENTS_ARCH to all. Bundling all
> >>    architectures (x86, arm64, powerpc, riscv, s390, nds32) with zstd
> >>    shrinks pmu-events-in.o from 7.16 MiB (x86 + none) to 1.11 MiB
> >>    (all + zstd, -84.5%) and cuts the stripped perf binary from
> >>    13.32 MiB to 7.28 MiB (-45.4%), with ~3 ms median wall-clock
> >>    overhead on 'perf stat true'.
> >
> > Ping. Sashiko reviewed the patches, and they are clean:
> > https://sashiko.dev/#/patchset/20261116070038.2968725-1-irogers%40googl=
e.com
> > The series adds a small decompression cost but yields much smaller
> > binaries and cross-architecture JSON event/metric support (still
> > optional but defaulted on given the cost is now minimal).
>
> Hi Ian
>
> I have an observation while trying this on powerpc.
>
> =E2=80=9Cmake=E2=80=9D is picking all arch, logs showed json under pmu-ev=
ents/arch/x86 and other arch as well which is good.
> But perf list on powerpc shows "Memory_BW: [Grouping from Top-down Microa=
rchitecture Analysis Metrics spreadsheet]=E2=80=9D
>
> Below iis difference in =E2=80=9Cperf list=E2=80=9D, without/with this pa=
tchset:
>
> --- cmp1 2026-11-25 17:24:21.433570078 -0500
> +++ cmp2 2026-11-25 17:24:29.133570078 -0500
> @@ -31,7 +31,7 @@ Instruction_Stats
>  LOCAL_NODE_PUMP_RETRY_RATIO_P01
>  LOCAL_NODE_PUMP_RETRY_RATIO_P23
>  Memory
> -Memory_BW
> +Memory_BW [Grouping from Top-down Microarchitecture Analysis Metrics spr=
eadsheet]
>  Others
>  PowerBUS_Frequency
>  REMOTE_NODE_PUMPS_RETRIES_RATIO_P01
>
> powerpc's nest_metrics.json uses Memory_BW with no description of its own=
, so I think it picks up x86=E2=80=99s.
> Do we need update in describe_metricgroup() to handle this Ian ?
>
> Note: While trying this on top of tmp.perf-tools-next,  patch 8 and patch=
 10 has conflict on =E2=80=99tests/make=E2=80=9D, I applied it.

Hi Athira,

That looks like a bug in how we are handling metric group descriptions
when they are shared across architectures. Since the description is
being picked up from x86, we should update describe_metricgroup() to
ensure it only uses the description if it's explicitly defined for
that architecture or handle the overlap more gracefully. I'll look
into a fix for this.

Thanks for catching this and letting me know! I'll also address the
merge conflict.

Thanks,
Ian

> >
> > Thanks,
> > Ian
>
>

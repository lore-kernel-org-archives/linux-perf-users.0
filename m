Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796755856;
	b=suRP2B5+czy79KUUBe7JSahDLBhe+k3x3XJDp8ZpawC/ez6UvLV1cIu1kXOJpNLG6cJ8
	 JaYeMUNRTQ4SpIQIWCDvPzWqtI0xNrLIKmSP0MQzhDbNYeDXKa+BRTqw5u3q19B3/5xpQ
	 sYA7oHgkoKHZo49/p9tlzpfRGVcj18Fvy0qBK/ZQIm8NcQK5ynmbvuuhmiF+Hvfryg9x3
	 eDR9hhCBBsVt/7rn09+OadAYsqXizAPiFtrY2+o6lcWz9/Q0pggLo84zJn3YlR7+qJwod
	 Y75unc9rTz+2V33HQKgG5EeHrXMySGqS2pu5xSDAL46uoNBmrcQuran8bt6YUb43G1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ooB7tgBWLs5tQQYekeN3m8WflzNDiUTBllPZy1JLoqQ=;
	b=b9msPLUGpWn9/uv41RXYUz8NDLVqHbwLKVsr11QaPsilukE3OtpIDa5Gg32k497FBlGx
	 42isHrNamtBR+W0okhVeNaKR8WhJ9NUE136TgzlgEn+Ee2uJHgyhNpPQVZDSiNedG3YLM
	 xWrhTIQsCB+1trLo10pRxoyyny/56eh8YDKdpNIxx/LTYlXh4oiVrPuZ4+tEv6/qpN5zy
	 ObJmqzPsgFuBRNB1U3OGI9lVIM4o1JpU7ZF/1ugjO5g3YcbSaHJdqVCMnfASAMatC2D75
	 UGkqZ8a1MwzMn/d0sjcQOqNEJ4PZsnfbtL8NDMiihvgRbYcKMhRq5isiVuae2QbtVHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CLLCkDbd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B03A606A32D
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 18:50:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B03A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CLLCkDbd
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55c7445cf85so26501cf.1
        for <linux-perf-users@vger.kernel.org>; Tue, 08 Dec 2026 10:50:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796755854; cv=none;
        d=google.com; s=arc-20260327;
        b=QrPkBDwencnK/yaiDjAwqssTqjU0fqGQFXy4eKYRp/xCYAOweod2kYs83iSDwy50Qc
         SbC0/rdANNDm6dAkDqbcT8uHzwuJix/kM+h1WRrM1B//4L4dDRzrnwEn5kRA16Rafigy
         PMNVI8BHqTnXvFvZCBsgd0jkLWe6ukQmWcj80JZMYHuXWS6a1+IynGqTH6UOSf9owt/l
         cWQ7o48hUHVTPCykjgppFFbgTjBDSYE7PgSvDyBuOIQgQF5URQf4xh/BDJNQe4nE+SzC
         j2a57ADgsbHuHSF5XUCPnMEbTPatEXBOmozaiNZxaS/N+KlGsFtjBveT6CZAwW8nTZTc
         vFeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ooB7tgBWLs5tQQYekeN3m8WflzNDiUTBllPZy1JLoqQ=;
        fh=BuA3oQ1Q0VJ8VVZTxzXWjzirRHCZ1T9Jt+X0NTAP5S4=;
        b=jzkJFl+Yhh/CRutsmYe/STyXhNycfpuDxkaPTxZOP87mrEvXwtVIhA4zQoHpXKPctx
         d5jMW2hfLzIcMEbt7ylgk6lRQ7xsN1MDnX6J0YYO48K9Lc18wMTNNNW4Zb7VtXzuNlvE
         ns5fIOrY12ba+0oN35kt6DBkRwp1dBtt+w1PyA5x5CQFD9m7hXkrYOh26kZ8LT0Q0Bt8
         llMuItY3PZUDtcLyxl0gbTpDX2s7N3F8IvDValvIZMuDKIA7UK3K0M9q86BLP/iF8gzf
         ZowKtLNs8uxii5KANwbntM0V+ukly+UXLfBx0ZAn9W02ZHXYObDeH5aToTNOHRAqQM4Z
         cheg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796755854; x=1797360654; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ooB7tgBWLs5tQQYekeN3m8WflzNDiUTBllPZy1JLoqQ=;
        b=CLLCkDbd0jy4FHTfjCVpNZYSOqmRbPaDezzQ5diCl6uxl5MNft7U2Z8A56+Y8CvCH3
         1MgQPCLZ3jvJ1nGR2de1oxDCE1DbJRyWEne19VzR8yn4BJKbqsAppGVMWuGGtEvdt15g
         eMHS3XKBPq7I0AQdZkpXRiY9H2c4ehQDKiQ/azD/ieslymPL4aJRFtbqdsJAWQEh5DVF
         L0PU3+dBX1ODiSPVQdkzrtRXkFBsaMbkAgVV37ZFGHQqDoDPtovkRE3nXmkhCRAZVupx
         HHH5si+94ncX8QgbJADBWmPip4K0Ycy/z9MvnHVX0ObII5CsfI3QuXZnlW5fJUgjjP3Z
         Vn0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755854; x=1797360654;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ooB7tgBWLs5tQQYekeN3m8WflzNDiUTBllPZy1JLoqQ=;
        b=ZISSW1M8TDDL639PMO9XD7AT/fThIW+MGdQWat2wqDNY2OrZJe5IEzB3FHnYE8Lf22
         pbJcXA2YO0n96Qaj4BSjVdQ6ySehnFnkb5EuMtMhPeBdRftU1oxPrRkoSCzFyCEdq4E4
         BKeF7MqcHO4K/jkCnzYmn16nsa85hwKQukeasbwludTjucxf69k/jNUpYB9Xs0FeCFsr
         n5BosTKNoRSHlkHEEix36lmjAXlSu78ahBASvF2NY/1wk8+P4F6RAVCk0tqV/PTaJZo0
         bL03nL/6eYIs5fZgmyB5O/12hneJiDtZ13xNMaXRX4lCxD6Y5uZ5TyXo9Hgx+PpsaXZT
         a9ig==
X-Forwarded-Encrypted: i=1; AL+hErHuGbuX4LG+jHS1m1cY7mbvezgUlUnsa5UTLi9VnEA8ZtLtR6MCOl3RR1cgUt32xDzsocwyzGERGcRjayMpkC8u@vger.kernel.org
X-Gm-Message-State: APuU4Z/Shq0QR7uJPAKSqrX2RT1mcUZLNSOlK3Aoieq0v2wYIHOKB0L5
	6ocoNbwui3/ZgsZjrZVvoVKwqNTol/jkanAYJ/p+oJy38gro9xsoOhnB8iu4BhghH30lji+JaBJ
	sa8G8h3Ks1ox48558bDNw5e8dltNsiVhOSllhzB8e
X-Gm-Gg: AZFdTZftLRnwtLCAGK0viUF14LNqReZum6y90ldHdNmifUtNqyUtq1rAuSobQeis8gn
	h2ddz6TN/NHTYER/QOBcHuzLxXiH6qsOJTRSuC5HJbp39/Erdy5adnvYaO2SQG4iszUw4VLqmNV
	ap/8DBWJsmZ3qKvnECGWHKDWb6CMtxkGqdPpnI/1zz6axxkmJoz98l8kaphdfRFLThRQHmXTlwN
	uAsNKONWI/FOCFQKWdQfzAJrPz1Wj8xy08kLr2xzGVdZ7OVZwOaPU5vepr3Y1ty8vlqDOmrD5Gz
	it8/EnNtdVqh5kMczfPI5qVmgZws+0St24WUrVHiHwfa7VrRgxqUFVmoTD+9M7w8ysaAsG9lOgh
	iG0QUXZE4afVJwnPeuoiNvFkrD0tFWkBfPVVE7JP75DlaOgtcgG4FZwuROvmnkSPdWW4ONJKwDM
	wdv5oueGF46LY/nw==
X-Received: by 2002:a05:622a:c06:b0:55e:36a1:3b1 with SMTP id
 d75a77b69052e-55e7d42d883mr475781cf.17.1796755853282; Tue, 08 Dec 2026
 10:50:53 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207161601.1483420-1-lalitmaganti@gmail.com> <20261207161601.1483420-4-lalitmaganti@gmail.com>
In-Reply-To: <20261207161601.1483420-4-lalitmaganti@gmail.com>
From: Ian Rogers <irogers@google.com>
Date: Tue, 8 Dec 2026 10:50:41 -0800
X-Gm-Features: Aa3M54pvULsXYP9OyYJOBrBupkvb15fjTbInaNt-7diJffiiNraNi9Z3cbcQgXA
Message-ID: <CAP-5=fVhQcLHgCTVJCDMNbqqHg3S-G1O5-S=9+HvMzk+jAhQsg@mail.gmail.com>
Subject: Re: [PATCH v2 3/4] perf python: Add perfetto script to open profiles
 in the Perfetto UI
To: Lalit Maganti <lalitmaganti@gmail.com>
Cc: acme@kernel.org, namhyung@kernel.org, adrian.hunter@intel.com, 
	james.clark@linaro.org, jolsa@kernel.org, mark.rutland@arm.com, 
	alexander.shishkin@linux.intel.com, peterz@infradead.org, mingo@redhat.com, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 8:16=E2=80=AFAM Lalit Maganti <lalitmaganti@gmail.co=
m> wrote:
>
> Add a script that converts the samples in a perf.data file to a
> Perfetto trace and opens it in the Perfetto UI (https://ui.perfetto.dev):
>
>   $ perf record -g -- ./workload
>   $ perf script perfetto
>   Wrote 4496 samples to perf.pftrace
>
> Unlike a flame graph, the trace keeps the time of every sample, so the
> UI can show what each thread was running over time, as well as flame
> graphs for any time range, thread or process.
>
> Samples are written as StackSample packets [1], one stream per perf
> event. Each sample has:
>  - the pid, tid and comm of the thread
>  - the cpu, if recorded, and user or kernel mode
>  - the callchain (symbol, DSO and kernel/user for each frame), or just
>    the sampled symbol if there is no callchain
>  - the period as its weight
>
> Timestamps use the clock from perf record -k if one was given, and the
> perf clock otherwise.
>
> The few protobuf messages needed are encoded by hand, so the script
> doesn't depend on the protobuf package. Strings, frames and callstacks
> are interned as samples are read, so only the interning tables stay in
> memory.

I like the code to be idiomatic, so not using the protobuf package
feels unfortunate. I can imagine Linux distributions being happy
though. Everything else looks great, but the issues flagged by Sashiko
should be addressed otherwise they will end up in the bug tracker.

Thanks,
Ian

> The UI can only fetch traces from http://127.0.0.1:9001, so the script
> serves the trace there, only to the UI, until it has been fetched.
> -n/--no-open just writes the file.
>
> Also add a shell test that converts a recording of the noploop
> workload and checks the sample count and the strings in the trace.
>
> [1] https://github.com/google/perfetto/blob/main/protos/perfetto/trace/pr=
ofiling/stack_sample.proto
>
> Signed-off-by: Lalit Maganti <lalitmaganti@gmail.com>
> ---
>  tools/perf/python/perfetto.py             | 626 ++++++++++++++++++++++
>  tools/perf/tests/shell/script_perfetto.sh |  72 +++
>  2 files changed, 698 insertions(+)
>  create mode 100755 tools/perf/python/perfetto.py
>  create mode 100755 tools/perf/tests/shell/script_perfetto.sh
>
> diff --git a/tools/perf/python/perfetto.py b/tools/perf/python/perfetto.p=
y
> new file mode 100755
> index 000000000000..1fae760ed281
> --- /dev/null
> +++ b/tools/perf/python/perfetto.py
> @@ -0,0 +1,626 @@
> +#!/usr/bin/env python3
> +# SPDX-License-Identifier: GPL-2.0
> +"""perfetto.py - Convert perf.data samples to a Perfetto trace and open =
it in the Perfetto UI
> +
> +Samples are written as Perfetto StackSample packets, a stable trace form=
at for
> +callstack samples from any profiler:
> +https://github.com/google/perfetto/blob/main/protos/perfetto/trace/profi=
ling/stack_sample.proto
> +
> +The protobuf wire format is simple enough that the few messages needed a=
re
> +encoded by hand below, which avoids a dependency on the protobuf package=
 and
> +generated bindings. The field numbers in this file are taken from the .p=
roto
> +files under protos/perfetto/trace/ in the Perfetto repository and are st=
able.
> +"""
> +from __future__ import annotations
> +
> +import argparse
> +import http
> +import http.server
> +import os
> +import sys
> +import time
> +import urllib.parse
> +import webbrowser
> +from collections.abc import Hashable
> +from dataclasses import dataclass, field
> +from enum import IntEnum
> +from typing import BinaryIO, Dict, Optional, Tuple
> +
> +import perf
> +
> +# The only port that the Content Security Policy of ui.perfetto.dev allo=
ws
> +# fetching traces from.
> +UI_FETCH_PORT =3D 9001
> +
> +# perf reports these when the sample type lacks PERF_SAMPLE_CPU/TID/TIME=
.
> +# The perf module gives the cpu as unsigned, but the pid and tid as sign=
ed.
> +NO_CPU =3D 0xffffffff
> +NO_ID =3D -1
> +NO_TIME =3D 0xffffffffffffffff
> +
> +# Values of the enums in the Perfetto protos used below.
> +
> +
> +class BuiltinClock(IntEnum):
> +    """perfetto.protos.BuiltinClock."""
> +    REALTIME =3D 1
> +    MONOTONIC =3D 3
> +    MONOTONIC_RAW =3D 5
> +    BOOTTIME =3D 6
> +    PERF =3D 10
> +
> +
> +class SequenceFlags(IntEnum):
> +    """perfetto.protos.TracePacket.SequenceFlags."""
> +    SEQ_INCREMENTAL_STATE_CLEARED =3D 1
> +    SEQ_NEEDS_INCREMENTAL_STATE =3D 2
> +
> +
> +class FrameKind(IntEnum):
> +    """perfetto.protos.Frame.Kind."""
> +    KIND_NATIVE =3D 1
> +    KIND_KERNEL =3D 2
> +
> +
> +class StackSampleMode(IntEnum):
> +    """perfetto.protos.StackSample.Mode."""
> +    MODE_USER =3D 1
> +    MODE_KERNEL =3D 2
> +
> +
> +class StackSampleUnit(IntEnum):
> +    """perfetto.protos.StackSample.Unit."""
> +    UNIT_NANOSECONDS =3D 1
> +    UNIT_CPU_CYCLES =3D 2
> +    UNIT_INSTRUCTIONS =3D 3
> +    UNIT_PAGE_FAULTS =3D 5
> +    UNIT_CACHE_MISSES =3D 6
> +    UNIT_CACHE_REFERENCES =3D 7
> +    UNIT_BRANCH_MISSES =3D 8
> +    UNIT_COUNT =3D 9
> +
> +
> +# Field numbers of the messages in the Perfetto protos used below.
> +
> +
> +class TraceField(IntEnum):
> +    """perfetto.protos.Trace."""
> +    PACKET =3D 1
> +
> +
> +class TracePacketField(IntEnum):
> +    """perfetto.protos.TracePacket."""
> +    PROCESS_TREE =3D 2
> +    CLOCK_SNAPSHOT =3D 6
> +    TIMESTAMP =3D 8
> +    TRUSTED_PACKET_SEQUENCE_ID =3D 10
> +    INTERNED_DATA =3D 12
> +    SEQUENCE_FLAGS =3D 13
> +    TIMESTAMP_CLOCK_ID =3D 58
> +    TRACE_PACKET_DEFAULTS =3D 59
> +    STACK_SAMPLE =3D 135
> +
> +
> +class TracePacketDefaultsField(IntEnum):
> +    """perfetto.protos.TracePacketDefaults."""
> +    TIMESTAMP_CLOCK_ID =3D 58
> +    STACK_SAMPLE_DEFAULTS =3D 100
> +
> +
> +class ClockSnapshotField(IntEnum):
> +    """perfetto.protos.ClockSnapshot."""
> +    CLOCKS =3D 1
> +    PRIMARY_TRACE_CLOCK =3D 2
> +
> +
> +class ClockField(IntEnum):
> +    """perfetto.protos.ClockSnapshot.Clock."""
> +    CLOCK_ID =3D 1
> +    TIMESTAMP =3D 2
> +
> +
> +class InternedDataField(IntEnum):
> +    """perfetto.protos.InternedData."""
> +    FUNCTION_NAMES =3D 5
> +    FRAMES =3D 6
> +    CALLSTACKS =3D 7
> +    MAPPING_PATHS =3D 17
> +    MAPPINGS =3D 19
> +    STACK_SAMPLE_TASK_CONTEXTS =3D 48
> +    STACK_SAMPLE_EXECUTION_CONTEXTS =3D 49
> +
> +
> +class InternedStringField(IntEnum):
> +    """perfetto.protos.InternedString."""
> +    IID =3D 1
> +    STR =3D 2
> +
> +
> +class MappingField(IntEnum):
> +    """perfetto.protos.Mapping."""
> +    IID =3D 1
> +    PATH_STRING_IDS =3D 7
> +
> +
> +class FrameField(IntEnum):
> +    """perfetto.protos.Frame."""
> +    IID =3D 1
> +    FUNCTION_NAME_ID =3D 2
> +    MAPPING_ID =3D 3
> +    KIND =3D 7
> +
> +
> +class CallstackField(IntEnum):
> +    """perfetto.protos.Callstack."""
> +    IID =3D 1
> +    FRAME_IDS =3D 2
> +
> +
> +class TaskContextField(IntEnum):
> +    """perfetto.protos.StackSample.TaskContext."""
> +    IID =3D 1
> +    PID =3D 2
> +    TID =3D 3
> +
> +
> +class ExecutionContextField(IntEnum):
> +    """perfetto.protos.StackSample.ExecutionContext."""
> +    IID =3D 1
> +    CPU =3D 2
> +    MODE =3D 3
> +
> +
> +class StackSampleField(IntEnum):
> +    """perfetto.protos.StackSample."""
> +    TASK_CONTEXT_IID =3D 2
> +    EXECUTION_CONTEXT_IID =3D 4
> +    CALLSTACK_IID =3D 6
> +    PRIMARY_WEIGHT =3D 11
> +
> +
> +class StackSampleDefaultsField(IntEnum):
> +    """perfetto.protos.StackSampleDefaults."""
> +    SOURCE =3D 1
> +    PRIMARY_DESCRIPTOR =3D 2
> +
> +
> +class CounterDescriptorField(IntEnum):
> +    """perfetto.protos.StackSample.CounterDescriptor."""
> +    NAME =3D 2
> +    UNIT =3D 3
> +
> +
> +class ProcessTreeField(IntEnum):
> +    """perfetto.protos.ProcessTree."""
> +    PROCESSES =3D 1
> +    THREADS =3D 2
> +
> +
> +class ProcessField(IntEnum):
> +    """perfetto.protos.ProcessTree.Process."""
> +    PID =3D 1
> +    CMDLINE =3D 3
> +    CMDLINE_IS_COMM =3D 9
> +
> +
> +class ThreadField(IntEnum):
> +    """perfetto.protos.ProcessTree.Thread."""
> +    TID =3D 1
> +    NAME =3D 2
> +    TGID =3D 3
> +
> +
> +# The BuiltinClock of the clockids that perf record -k accepts.
> +CLOCKID_TO_BUILTIN_CLOCK =3D {
> +    time.CLOCK_REALTIME: BuiltinClock.REALTIME,
> +    time.CLOCK_MONOTONIC: BuiltinClock.MONOTONIC,
> +    time.CLOCK_MONOTONIC_RAW: BuiltinClock.MONOTONIC_RAW,
> +    time.CLOCK_BOOTTIME: BuiltinClock.BOOTTIME,
> +}
> +
> +# The unit of the sample period of perf events. The period of events tha=
t are
> +# not listed is a plain count of the event.
> +EVENT_UNITS =3D {
> +    'cpu-clock': StackSampleUnit.UNIT_NANOSECONDS,
> +    'task-clock': StackSampleUnit.UNIT_NANOSECONDS,
> +    'cycles': StackSampleUnit.UNIT_CPU_CYCLES,
> +    'cpu-cycles': StackSampleUnit.UNIT_CPU_CYCLES,
> +    'instructions': StackSampleUnit.UNIT_INSTRUCTIONS,
> +    'page-faults': StackSampleUnit.UNIT_PAGE_FAULTS,
> +    'faults': StackSampleUnit.UNIT_PAGE_FAULTS,
> +    'cache-misses': StackSampleUnit.UNIT_CACHE_MISSES,
> +    'cache-references': StackSampleUnit.UNIT_CACHE_REFERENCES,
> +    'branch-misses': StackSampleUnit.UNIT_BRANCH_MISSES,
> +}
> +
> +
> +class WireType(IntEnum):
> +    """The protobuf wire types used below."""
> +    VARINT =3D 0
> +    LEN =3D 2
> +
> +
> +# A field's tag is its number shifted above the wire type bits.
> +WIRE_TYPE_BITS =3D 3
> +
> +# A varint stores 7 bits per byte, with the top bit set on all but the l=
ast.
> +VARINT_PAYLOAD_BITS =3D 7
> +VARINT_PAYLOAD_MASK =3D (1 << VARINT_PAYLOAD_BITS) - 1
> +VARINT_CONTINUATION =3D 1 << VARINT_PAYLOAD_BITS
> +
> +
> +def varint(value: int) -> bytes:
> +    """Encodes a non-negative integer as a protobuf varint."""
> +    out =3D bytearray()
> +    while value > VARINT_PAYLOAD_MASK:
> +        out.append((value & VARINT_PAYLOAD_MASK) | VARINT_CONTINUATION)
> +        value >>=3D VARINT_PAYLOAD_BITS
> +    out.append(value)
> +    return bytes(out)
> +
> +
> +def tag(field_id: int, wire_type: WireType) -> bytes:
> +    """Encodes the tag that starts a protobuf field."""
> +    return varint((field_id << WIRE_TYPE_BITS) | wire_type)
> +
> +
> +def varint_field(field_id: int, value: int) -> bytes:
> +    """Encodes a protobuf field with the varint wire type."""
> +    return tag(field_id, WireType.VARINT) + varint(value)
> +
> +
> +def bytes_field(field_id: int, value: bytes) -> bytes:
> +    """Encodes a protobuf field with the length-delimited wire type.
> +
> +    This is the encoding of strings, bytes and nested messages.
> +    """
> +    return tag(field_id, WireType.LEN) + varint(len(value)) + value
> +
> +
> +def string_field(field_id: int, value: str) -> bytes:
> +    """Encodes a protobuf string field."""
> +    return bytes_field(field_id, value.encode('utf-8', errors=3D'replace=
'))
> +
> +
> +def event_unit(event: str) -> int:
> +    """Returns the StackSample.Unit of the sample period of a perf event=
."""
> +    # Reduce names such as "cpu_core/cycles/ppp" and "cycles:u" to "cycl=
es".
> +    parts =3D event.split('/')
> +    name =3D parts[1] if len(parts) =3D=3D 3 else event
> +    return EVENT_UNITS.get(name.split(':')[0], StackSampleUnit.UNIT_COUN=
T)
> +
> +
> +@dataclass
> +class Sequence:
> +    """The interning state of a Perfetto packet sequence.
> +
> +    There is one sequence per perf event so that each is its own stream =
of
> +    samples in Perfetto. Messages that repeat between samples are writte=
n once
> +    in the InternedData of the first packet that needs them and are refe=
rred to
> +    by their interning id (iid) afterwards.
> +    """
> +    seq_id: int
> +    # The iids of the interned messages of each InternedData field.
> +    iids: Dict[int, Dict[Hashable, int]] =3D field(default_factory=3Ddic=
t)
> +    # InternedData that no packet has carried yet.
> +    pending: bytearray =3D field(default_factory=3Dbytearray)
> +
> +    def _intern(self, field_id: int, key: Hashable) -> Tuple[int, bool]:
> +        """Returns the iid of key in an InternedData field and if it is =
new."""
> +        table =3D self.iids.setdefault(field_id, {})
> +        iid =3D table.get(key)
> +        if iid is not None:
> +            return iid, False
> +        iid =3D len(table) + 1
> +        table[key] =3D iid
> +        return iid, True
> +
> +    def _add(self, field_id: int, message: bytes) -> None:
> +        """Queues an interned message for the next packet."""
> +        self.pending +=3D bytes_field(field_id, message)
> +
> +    def _string(self, field_id: int, value: str) -> int:
> +        """Interns an InternedString."""
> +        iid, new =3D self._intern(field_id, value)
> +        if new:
> +            self._add(field_id, varint_field(InternedStringField.IID, ii=
d) +
> +                      string_field(InternedStringField.STR, value))
> +        return iid
> +
> +    def _mapping(self, dso: str, kernel: Optional[bool]) -> int:
> +        """Interns a Mapping, the Perfetto equivalent of a DSO."""
> +        # Perfetto knows the kernel image by the path "/kernel".
> +        path =3D 'kernel' if kernel and dso =3D=3D '[kernel.kallsyms]' e=
lse dso
> +        iid, new =3D self._intern(InternedDataField.MAPPINGS, path)
> +        if new:
> +            path_iid =3D self._string(InternedDataField.MAPPING_PATHS, p=
ath)
> +            self._add(InternedDataField.MAPPINGS,
> +                      varint_field(MappingField.IID, iid) +
> +                      varint_field(MappingField.PATH_STRING_IDS, path_ii=
d))
> +        return iid
> +
> +    def frame(self, symbol: str, dso: str, kernel: Optional[bool]) -> in=
t:
> +        """Interns a Frame. kernel is None if it is not known."""
> +        iid, new =3D self._intern(InternedDataField.FRAMES, (symbol, dso=
, kernel))
> +        if new:
> +            name_iid =3D self._string(InternedDataField.FUNCTION_NAMES, =
symbol)
> +            frame =3D (varint_field(FrameField.IID, iid) +
> +                     varint_field(FrameField.FUNCTION_NAME_ID, name_iid)=
 +
> +                     varint_field(FrameField.MAPPING_ID, self._mapping(d=
so, kernel)))
> +            if kernel is not None:
> +                kind =3D FrameKind.KIND_KERNEL if kernel else FrameKind.=
KIND_NATIVE
> +                frame +=3D varint_field(FrameField.KIND, kind)
> +            self._add(InternedDataField.FRAMES, frame)
> +        return iid
> +
> +    def callstack(self, frame_iids: Tuple[int, ...]) -> int:
> +        """Interns a Callstack of Frame iids, outermost frame first."""
> +        iid, new =3D self._intern(InternedDataField.CALLSTACKS, frame_ii=
ds)
> +        if new:
> +            callstack =3D varint_field(CallstackField.IID, iid) + b''.jo=
in(
> +                varint_field(CallstackField.FRAME_IDS, frame_iid) for fr=
ame_iid in frame_iids)
> +            self._add(InternedDataField.CALLSTACKS, callstack)
> +        return iid
> +
> +    def task(self, pid: int, tid: int) -> int:
> +        """Interns a StackSample.TaskContext."""
> +        iid, new =3D self._intern(InternedDataField.STACK_SAMPLE_TASK_CO=
NTEXTS, (pid, tid))
> +        if new:
> +            self._add(InternedDataField.STACK_SAMPLE_TASK_CONTEXTS,
> +                      varint_field(TaskContextField.IID, iid) +
> +                      varint_field(TaskContextField.PID, pid) +
> +                      varint_field(TaskContextField.TID, tid))
> +        return iid
> +
> +    def exec(self, cpu: Optional[int], mode: Optional[StackSampleMode]) =
-> int:
> +        """Interns a StackSample.ExecutionContext."""
> +        field_id =3D InternedDataField.STACK_SAMPLE_EXECUTION_CONTEXTS
> +        iid, new =3D self._intern(field_id, (cpu, mode))
> +        if new:
> +            context =3D varint_field(ExecutionContextField.IID, iid)
> +            if cpu is not None:
> +                context +=3D varint_field(ExecutionContextField.CPU, cpu=
)
> +            if mode is not None:
> +                context +=3D varint_field(ExecutionContextField.MODE, mo=
de)
> +            self._add(field_id, context)
> +        return iid
> +
> +
> +class PerfettoWriter:
> +    """Writes perf samples to a Perfetto trace file."""
> +
> +    def __init__(self, out: BinaryIO) -> None:
> +        self.out =3D out
> +        self.session: Optional[perf.session] =3D None
> +        self.sequences: Dict[str, Sequence] =3D {}
> +        # The pid and comm of each tid. Processes are the entries with t=
id =3D=3D pid.
> +        self.threads: Dict[int, Tuple[int, str]] =3D {}
> +        # The BuiltinClock of sample times and the time of the first sam=
ple.
> +        self.clock: Optional[Tuple[int, int]] =3D None
> +        self.nr_samples =3D 0
> +        self.nr_skipped =3D 0
> +
> +    def _write_packet(self, packet: bytes) -> None:
> +        """Writes a TracePacket. A trace is a stream of Trace.packet fie=
lds."""
> +        self.out.write(bytes_field(TraceField.PACKET, packet))
> +
> +    def _write_clock(self, first_time: int) -> Tuple[int, int]:
> +        """Declares the clock of sample times as the clock of the trace.=
"""
> +        assert self.session is not None
> +        clockid =3D self.session.clockid
> +        clock =3D BuiltinClock.PERF
> +        if clockid is not None:
> +            clock =3D CLOCKID_TO_BUILTIN_CLOCK.get(clockid, BuiltinClock=
.PERF)
> +        # Perfetto drops packets that are in a clock that no ClockSnapsh=
ot
> +        # relates to the trace clock, so make the sample clock the trace=
 clock.
> +        snapshot =3D (bytes_field(ClockSnapshotField.CLOCKS,
> +                                varint_field(ClockField.CLOCK_ID, clock)=
 +
> +                                varint_field(ClockField.TIMESTAMP, first=
_time)) +
> +                    varint_field(ClockSnapshotField.PRIMARY_TRACE_CLOCK,=
 clock))
> +        self._write_packet(bytes_field(TracePacketField.CLOCK_SNAPSHOT, =
snapshot))
> +        return clock, first_time
> +
> +    def _sequence(self, event: str, first_time: int) -> Sequence:
> +        """Returns the sequence of a perf event, starting it if it is ne=
w."""
> +        seq =3D self.sequences.get(event)
> +        if seq is None:
> +            seq =3D Sequence(seq_id=3Dlen(self.sequences) + 1)
> +            self.sequences[event] =3D seq
> +            if self.clock is None:
> +                self.clock =3D self._write_clock(first_time)
> +            descriptor =3D (string_field(CounterDescriptorField.NAME, ev=
ent) +
> +                          varint_field(CounterDescriptorField.UNIT, even=
t_unit(event)))
> +            sample_defaults =3D (
> +                string_field(StackSampleDefaultsField.SOURCE, 'linux.per=
f') +
> +                bytes_field(StackSampleDefaultsField.PRIMARY_DESCRIPTOR,=
 descriptor))
> +            defaults =3D (
> +                varint_field(TracePacketDefaultsField.TIMESTAMP_CLOCK_ID=
, self.clock[0]) +
> +                bytes_field(TracePacketDefaultsField.STACK_SAMPLE_DEFAUL=
TS, sample_defaults))
> +            self._write_packet(
> +                varint_field(TracePacketField.TRUSTED_PACKET_SEQUENCE_ID=
, seq.seq_id) +
> +                varint_field(TracePacketField.SEQUENCE_FLAGS,
> +                             SequenceFlags.SEQ_INCREMENTAL_STATE_CLEARED=
) +
> +                bytes_field(TracePacketField.TRACE_PACKET_DEFAULTS, defa=
ults))
> +        return seq
> +
> +    def _update_names(self, pid: int, tid: int) -> None:
> +        """Records the current comm of the sampled thread and its proces=
s."""
> +        assert self.session is not None
> +        for task in (tid, pid) if pid not in self.threads else (tid,):
> +            thread =3D self.session.find_thread(pid, task)
> +            comm =3D thread.comm() if thread is not None else None
> +            if comm is not None:
> +                self.threads[task] =3D (pid, comm)
> +
> +    def process_sample(self, sample: perf.sample_event) -> None:
> +        """Writes a perf sample as a StackSample packet."""
> +        if sample.sample_time =3D=3D NO_TIME:
> +            self.nr_skipped +=3D 1
> +            return
> +        self.nr_samples +=3D 1
> +        event =3D str(sample.evsel)
> +        if event.startswith('evsel(') and event.endswith(')'):
> +            event =3D event[len('evsel('):-1]
> +        seq =3D self._sequence(event, sample.sample_time)
> +
> +        stack_sample =3D b''
> +        pid, tid =3D sample.sample_pid, sample.sample_tid
> +        if NO_ID not in (pid, tid):
> +            self._update_names(pid, tid)
> +            stack_sample +=3D varint_field(StackSampleField.TASK_CONTEXT=
_IID, seq.task(pid, tid))
> +
> +        # perf callchains are innermost frame first, Perfetto's are the =
reverse.
> +        leaf_kernel: Optional[bool] =3D None
> +        callchain =3D sample.callchain
> +        if callchain is not None and len(callchain) > 0:
> +            leaf_kernel =3D callchain[0].is_kernel
> +            frames =3D tuple(
> +                seq.frame(node.symbol or '[unknown]', node.dso or '[unkn=
own]', node.is_kernel)
> +                for node in reversed([callchain[i] for i in range(len(ca=
llchain))]))
> +        else:
> +            frames =3D (seq.frame(sample.symbol or '[unknown]',
> +                                sample.dso or '[unknown]', None),)
> +
> +        cpu =3D sample.sample_cpu if sample.sample_cpu !=3D NO_CPU else =
None
> +        mode: Optional[StackSampleMode] =3D None
> +        if leaf_kernel is not None:
> +            mode =3D StackSampleMode.MODE_KERNEL if leaf_kernel else Sta=
ckSampleMode.MODE_USER
> +        if cpu is not None or mode is not None:
> +            stack_sample +=3D varint_field(StackSampleField.EXECUTION_CO=
NTEXT_IID,
> +                                         seq.exec(cpu, mode))
> +
> +        stack_sample +=3D varint_field(StackSampleField.CALLSTACK_IID, s=
eq.callstack(frames))
> +        stack_sample +=3D varint_field(StackSampleField.PRIMARY_WEIGHT, =
sample.sample_period)
> +
> +        packet =3D (varint_field(TracePacketField.TIMESTAMP, sample.samp=
le_time) +
> +                  varint_field(TracePacketField.TRUSTED_PACKET_SEQUENCE_=
ID, seq.seq_id))
> +        if seq.pending:
> +            packet +=3D bytes_field(TracePacketField.INTERNED_DATA, byte=
s(seq.pending))
> +            seq.pending.clear()
> +        packet +=3D varint_field(TracePacketField.SEQUENCE_FLAGS,
> +                               SequenceFlags.SEQ_NEEDS_INCREMENTAL_STATE=
)
> +        packet +=3D bytes_field(TracePacketField.STACK_SAMPLE, stack_sam=
ple)
> +        self._write_packet(packet)
> +
> +    def finish(self) -> None:
> +        """Writes the names of all sampled processes and threads."""
> +        if self.clock is None:
> +            return
> +        tree =3D b''
> +        for tid, (pid, comm) in self.threads.items():
> +            if tid =3D=3D pid:
> +                tree +=3D bytes_field(ProcessTreeField.PROCESSES,
> +                                    varint_field(ProcessField.PID, pid) =
+
> +                                    string_field(ProcessField.CMDLINE, c=
omm) +
> +                                    varint_field(ProcessField.CMDLINE_IS=
_COMM, True))
> +            tree +=3D bytes_field(ProcessTreeField.THREADS,
> +                                varint_field(ThreadField.TID, tid) +
> +                                string_field(ThreadField.NAME, comm) +
> +                                varint_field(ThreadField.TGID, pid))
> +        # The names apply to the whole trace, so timestamp them with its=
 start.
> +        clock, first_time =3D self.clock
> +        self._write_packet(bytes_field(TracePacketField.PROCESS_TREE, tr=
ee) +
> +                           varint_field(TracePacketField.TIMESTAMP, firs=
t_time) +
> +                           varint_field(TracePacketField.TIMESTAMP_CLOCK=
_ID, clock))
> +
> +
> +def convert(input_path: str, output_path: str) -> PerfettoWriter:
> +    """Converts a perf.data file to a Perfetto trace file."""
> +    with open(output_path, 'wb') as out:
> +        writer =3D PerfettoWriter(out)
> +        session =3D perf.session(perf.data(input_path), sample=3Dwriter.=
process_sample)
> +        writer.session =3D session
> +        try:
> +            session.process_events()
> +            writer.finish()
> +        finally:
> +            # Break the reference cycle through the bound method callbac=
k.
> +            writer.session =3D None
> +    return writer
> +
> +
> +class TraceServer(http.server.HTTPServer):
> +    """A HTTP server that serves a single trace file to the Perfetto UI.=
"""
> +
> +    def __init__(self, trace_path: str, origin: str) -> None:
> +        super().__init__(('127.0.0.1', UI_FETCH_PORT), TraceRequestHandl=
er)
> +        self.trace_path =3D trace_path
> +        self.trace_url_path =3D '/' + urllib.parse.quote(os.path.basenam=
e(trace_path))
> +        self.origin =3D origin
> +        self.served =3D False
> +
> +
> +class TraceRequestHandler(http.server.BaseHTTPRequestHandler):
> +    """Serves the trace of a TraceServer and nothing else."""
> +    server: TraceServer
> +
> +    def do_GET(self) -> None:  # pylint: disable=3Dinvalid-name
> +        """Serves the trace file if that is what was requested."""
> +        if self.path !=3D self.server.trace_url_path:
> +            self.send_error(http.HTTPStatus.NOT_FOUND)
> +            return
> +        with open(self.server.trace_path, 'rb') as trace:
> +            data =3D trace.read()
> +        self.send_response(http.HTTPStatus.OK)
> +        self.send_header('Content-Type', 'application/octet-stream')
> +        self.send_header('Content-Length', str(len(data)))
> +        self.send_header('Access-Control-Allow-Origin', self.server.orig=
in)
> +        self.send_header('Cache-Control', 'no-cache')
> +        self.end_headers()
> +        self.wfile.write(data)
> +        self.server.served =3D True
> +
> +    def log_message(self, format: str, *args: object) -> None:  # pylint=
: disable=3Dredefined-builtin
> +        """Silences the per request logging of the base class."""
> +
> +
> +def open_in_ui(trace_path: str, origin: str) -> None:
> +    """Serves the trace on localhost until the Perfetto UI has fetched i=
t."""
> +    TraceServer.allow_reuse_address =3D True
> +    with TraceServer(trace_path, origin) as server:
> +        trace_url =3D f'http://127.0.0.1:{UI_FETCH_PORT}{server.trace_ur=
l_path}'
> +        url =3D f'{origin}/#!/?url=3D{urllib.parse.quote(trace_url, safe=
=3D"")}'
> +        if not webbrowser.open(url):
> +            print('No web browser found. If this machine is remote, forw=
ard the port with\n'
> +                  f'  ssh -L {UI_FETCH_PORT}:127.0.0.1:{UI_FETCH_PORT} <=
this machine>')
> +        print(f'Waiting for the Perfetto UI to fetch the trace, open:\n =
 {url}')
> +        while not server.served:
> +            server.handle_request()
> +
> +
> +def main() -> int:
> +    """Converts perf.data to a Perfetto trace and opens it in the Perfet=
to UI."""
> +    parser =3D argparse.ArgumentParser(
> +        description=3D'Convert perf.data to a Perfetto trace and open it=
 in the Perfetto UI')
> +    parser.add_argument('-i', '--input', default=3D'perf.data',
> +                        help=3D'perf.data file to read (default: perf.da=
ta)')
> +    parser.add_argument('-o', '--output', default=3D'perf.pftrace',
> +                        help=3D'Perfetto trace file to write (default: p=
erf.pftrace)')
> +    parser.add_argument('-n', '--no-open', action=3D'store_true',
> +                        help=3D'only write the trace, do not open it in =
the Perfetto UI')
> +    parser.add_argument('--origin', default=3D'https://ui.perfetto.dev',
> +                        help=3D'Perfetto UI to open the trace in (defaul=
t: https://ui.perfetto.dev)')
> +    args =3D parser.parse_args()
> +
> +    try:
> +        writer =3D convert(args.input, args.output)
> +    except (OSError, TypeError, ValueError) as err:
> +        # The perf module reports events it cannot handle as TypeError o=
r
> +        # ValueError. Do not leave a truncated trace behind.
> +        print(f'Failed to convert {args.input}: {err}', file=3Dsys.stder=
r)
> +        if os.path.exists(args.output):
> +            os.unlink(args.output)
> +        return 1
> +    if writer.nr_skipped:
> +        print(f'Skipped {writer.nr_skipped} samples without a time, reco=
rd with -T',
> +              file=3Dsys.stderr)
> +    print(f'Wrote {writer.nr_samples} samples to {args.output}')
> +    if writer.nr_samples =3D=3D 0:
> +        return 1
> +    if not args.no_open:
> +        open_in_ui(args.output, args.origin.rstrip('/'))
> +    return 0
> +
> +
> +if __name__ =3D=3D '__main__':
> +    sys.exit(main())
> diff --git a/tools/perf/tests/shell/script_perfetto.sh b/tools/perf/tests=
/shell/script_perfetto.sh
> new file mode 100755
> index 000000000000..87797b377922
> --- /dev/null
> +++ b/tools/perf/tests/shell/script_perfetto.sh
> @@ -0,0 +1,72 @@
> +#!/bin/bash
> +# SPDX-License-Identifier: GPL-2.0
> +# perf script perfetto tests
> +
> +set -e
> +
> +shelldir=3D$(dirname "$0")
> +# shellcheck source=3Dlib/setup_python.sh
> +. "${shelldir}"/lib/setup_python.sh
> +
> +# An uninstalled perf has the python module next to it, as in python-use=
.sh.
> +module_dir=3D$(dirname "$(which perf)")/python
> +if [ -d "${module_dir}" ]; then
> +  export PYTHONPATH=3D"${module_dir}${PYTHONPATH:+:${PYTHONPATH}}"
> +fi
> +
> +# Find perfetto.py in the install directory or, failing that, the source=
 tree.
> +script=3D"${PERF_EXEC_PATH}/python/perfetto.py"
> +if [ ! -f "${script}" ]; then
> +  script=3D"${shelldir}/../../python/perfetto.py"
> +fi
> +
> +perfdata=3D$(mktemp /tmp/__perf_test_script_perfetto.perf.data.XXXXX)
> +trace=3D$(mktemp /tmp/__perf_test_script_perfetto.pftrace.XXXXX)
> +
> +cleanup() {
> +  rm -f "${perfdata}" "${trace}"
> +  trap - EXIT TERM INT
> +}
> +
> +trap_cleanup() {
> +  echo "Unexpected signal in ${FUNCNAME[1]}"
> +  cleanup
> +  exit 1
> +}
> +trap trap_cleanup TERM INT
> +trap cleanup EXIT
> +
> +if ! "${PYTHON}" -c "import perf" 2> /dev/null; then
> +  echo "perf script perfetto test [Skipped: no perf python module]"
> +  exit 2
> +fi
> +
> +if ! perf record -o "${perfdata}" -e cpu-clock -g -- perf test -w noploo=
p > /dev/null 2>&1; then
> +  echo "perf script perfetto test [Skipped: failed to record cpu-clock]"
> +  exit 2
> +fi
> +nr_samples=3D$(perf script -i "${perfdata}" -F tid | wc -l)
> +
> +echo "Converting ${nr_samples} samples"
> +if ! output=3D$("${PYTHON}" "${script}" --no-open -i "${perfdata}" -o "$=
{trace}"); then
> +  echo "perf script perfetto test [Failed: conversion]"
> +  exit 1
> +fi
> +echo "${output}"
> +
> +if ! echo "${output}" | grep -q "Wrote ${nr_samples} samples"; then
> +  echo "perf script perfetto test [Failed: expected ${nr_samples} sample=
s]"
> +  exit 1
> +fi
> +
> +# Interned strings are stored as is in the trace, so the source of the s=
amples,
> +# the event and the symbol of the workload must all be in there.
> +for expected in linux.perf cpu-clock noploop; do
> +  if ! grep -q "${expected}" "${trace}"; then
> +    echo "perf script perfetto test [Failed: no ${expected} in trace]"
> +    exit 1
> +  fi
> +done
> +
> +echo "perf script perfetto test [Success]"
> +exit 0
> --
> 2.56.1
>

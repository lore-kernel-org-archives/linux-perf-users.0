Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797547506;
	b=eMbuTPI8UP3L4S+ve3ImF1JvdktyW8WT2QiQSUDHue1Y7JFhHtjc3dXwdvDr3/NVSCCj
	 caNx+Sieq7r25ktAk1N4OmJNTAnG/+NvFbqC4SIdCF5ypnyvXHLeDW890KOY2q4hysI8R
	 qu1+5S4gK4ILNSBXvx528xHktMJswc1qZeRNcvNXs6vwWqSHeoUzXNwAHcrKctbVirUIN
	 ShJH+iy4YDleQzl0CbCTRXce6anumsMDRSwZcs33DeHk6JA20yyMtbVy4a21KeY0RJLGJ
	 7S3aUbRsx35Fz3K9gnhdXFlq4LejNcwVVGoGEnjEG1+myobckZwtRbNfWUmVGSxRJMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797547506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OOyqq4jDd/Mn8ry/Ym5zlkCSLGuok2yYX9gTTrTuW/E=;
	b=2xjwvd0aJrWVEqQLD15BKzRAXR/z/CHoEbH5SofEOGqX8OPriVfR/RHMgVsDCKEhhCSw
	 K9dP867rGT8e8dXszIOTRwa2q/FtCgcDCr4mevWziuisuQnZ55ysliQVjpZRZe1z6JYw/
	 JjjIK13Vfvf844OO+aD2rZCIY9yQV1LaHF0ieWUTaiPFQy8QsQsUVhYhimiBAsg5s9Uhr
	 9ylsZDKTLCERrV0ZzQycb2FQB5Goba4Vb4hglC+rNtwHD9X10FX/NO2/gFyJTurQ9y8kP
	 H5B7lJN+ZOOI+4ex6/lyb1aRpcrYEAeoOrBJgAuMZLuj1JLUMnE80yxW0dc5sdAdtdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Jbel22Dp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB880606A31D
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 22:45:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB880606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Jbel22Dp
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1aefd1bf74aso21131c88.1
        for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 14:45:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797547505; cv=none;
        d=google.com; s=arc-20260327;
        b=S6zzXYj99DqDuohAc6mg3Reo5Qn9TurrheCOsE+RED9UTsyhywyCk6q1UFGJH3Ypcj
         mdfRkDFkLdfiQ9TpDcqfioX/QpHEqnqSeYzinz7sYQTCwgjMtKCzLHGnUp0FfosAG2ue
         40sVssfPtMI1kMfBcfEniYrT7D0anZxgwn4cvnsK6q2deqsODHjkyg4Oo6Tz1DmJGDY9
         rlPNz5jpUhRY8luT5x/l05ZicGbO3f6YcphHwW5hXVLmnaT0cucRC1IXXWi9WachR1tB
         mbGSfijFK2LGoFjbZoMaf2XpPGRqRKLhyHfFdn8bysCK/nZ0rOLZ65qO+kPdybf4JMNM
         P0jQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OOyqq4jDd/Mn8ry/Ym5zlkCSLGuok2yYX9gTTrTuW/E=;
        fh=OaJhhdMOgG8yKf2VqmDOgmuDkieFDgRyfCAqKVsXt08=;
        b=cJ+eQgDle6axAl46gX+9Z9NgcN6puMh1iXjgya8/pmceIAaoppB8gfcga4E80MiCrz
         dYawp3jhUj02E5I4rqrBrnoGttl1f4BgW+6heBfw/avyQR4KtOk4ifxYE1Bwu9qohr7n
         ecWMJgX9iplvJs0n4NxQHWjie/XJ0Yrw9/GJWjiHdEXy91+qPgaTH4hFwwkdfv/GttG2
         Rw+iSIRvLacEKtUzpfmV6e+yKVe4XPmC1u4fhgmP+pO7Rmecp4XEPiArMWl6mOR0UF/T
         c9rwjgB6yJFqbh83AY1q/85su3mDbax4zeSoMCoU7bhK0rGosOXearfZ+PRxe6shSUuI
         ncDw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797547505; x=1798152305; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OOyqq4jDd/Mn8ry/Ym5zlkCSLGuok2yYX9gTTrTuW/E=;
        b=Jbel22DpnXZ/MNC7QrEXlJvuMebCUqUhsqOZuzTAv/ky/RUyoj42cV5osBQaku4DdW
         K00d/DoYQvK7/r8mmrCWmlAYDfg12oTDxiHv2lYjscxPfYAwIX86Tg+zIDt4/LPnv3D5
         RHt3OXNvYPBc8+hnCiLqgTofAwXg5cgD5MggT38WiZr4Awok1bgtRtsu+oH50Y06FzP2
         L0yMDM9Jy41cFooE3JApmgMAKBmaaH2tC1eE4kQoE0RdoPY9dGkDU9sPsEO4HLChRfeQ
         J0u4sIOyEwJy9XkA7nd1o6N/O/+9S9qG62hdk/ir7YyJZEavLvBRqYzYSmHhuJ7/c4AI
         Gv8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797547505; x=1798152305;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OOyqq4jDd/Mn8ry/Ym5zlkCSLGuok2yYX9gTTrTuW/E=;
        b=ndAgYbuNDuK7C1lN+64lpj4qOp3k6w2tN/x/W+tGAp4SZV8PbDtRi+IbB4sJP2toUy
         hn5szH3mjJnFOZ2KV4A5PmMG/5vllUjuZAH131iAqB/P5zSVvRD+hEalTMxwwqLw0nbu
         51n5yD0kOnojkauh9Dse/PjdK39/NPTXMTP1rs3uXIswCcpeTnfYWkWxQe9a7Ui0hAWn
         iami1mYhKoKmWfk3uu5Z6XYPRtLw/SR/4l+jxXTE4bSjQhRUo972LFhtZUthDAydnw1x
         ItxUPx+IrePCKdmgT2/a6r0bDirFrCM77X8vI2ddXmBFPwMBR0hnAw2fVWY5MvJVDSq/
         FtDQ==
X-Forwarded-Encrypted: i=1; AL+hErFBhYf16b/GTGd6yW/aYbIWeIc7YuRt6KYm2B10vLT/Zwu0Qjw1GE/gJgow10UpwXQ6w1TdFcosFdqrDRa/82nd@vger.kernel.org
X-Gm-Message-State: AB4q+uGHrR8iiCyHVkQBGjKJP+pEEDPyrMGIksKlbSAVsQvxO9AL1JCe
	a7lNembkykm61pA57LepbXulYkXJ4pogxbddndmRARnFB1w1YD8/hKlm25tq+fZz4fFZic1AAiP
	8Ucprf2t52PxBGIOvjk+zDxfiYPA/1mr/1ZqCPD/U
X-Gm-Gg: AZFdTZfzhOhP5xmBEZXljtO+00aF8GtdemKaVGlOs7tcp/mw1uWwcJIgzm7Wd/8JtN1
	ZhX0wLcrZxnU1N+DbH8jXlOa/HYhACqlXRE4LzcAESApDjcZ/E1g3NGtvILqPLLkmV52xyY3dQq
	6ABv6GfrOQIkVqwqnOWkcWCGQ3wm9SlQSE5dAs4fZTdNK5Vp0FLXNtIBrO6Y9BKnSnEQaslV1eb
	NgURGgg458QOnwtu1nWYmCaHrul0DxUXVDahlU0vOKGQA4Xo9gmlHfPCiP+W75T3Vq8pktzfA1h
	G5lrzf8yk2MQh2krZaVPCYdF4W+mgj8VPPkxYaAC6AHsuYnLXILCI/OMLKv7vT34l8bG0cgBXsy
	W0fDZAICLIq8uo1cUY6+Ib+4pDdm+oi6PDMJKMOERhoL8NXr7+SD32j77fejeUG9PcpfmomeQhm
	MxIw==
X-Received: by 2002:a05:701b:4586:20b0:1b6:f9b:bdf9 with SMTP id
 a92af1059eb24-1bad0c0347dmr4568219c88.11.1797547504013; Thu, 17 Dec 2026
 14:45:04 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261111183209.1892421-1-ctshao@google.com> <av6k5QSkHPLjCyp7@google.com>
In-Reply-To: <av6k5QSkHPLjCyp7@google.com>
From: Chun-Tse Shao <ctshao@google.com>
Date: Thu, 17 Dec 2026 14:44:26 -0800
X-Gm-Features: Aa3M54qedc1pWwvCRPq669AHa2OT5py0Px4LY2h2fX9nsxsy6dCX2JTRqmfCm9A
Message-ID: <CAJpZYjVJ-A-=hdJGAUw4vCpm1nxW1DF3esvZjZfVBeidN91YHQ@mail.gmail.com>
Subject: Re: [PATCH v8] perf stat: Include PMU name and split uncore events
 per PMU in metric-only JSON output
To: Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Hang Zhengyang <hang.zhengyang1010@gmail.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 18, 2026 at 11:27=E2=80=AFPM Namhyung Kim <namhyung@kernel.org>=
 wrote:
>
> Hi CT,
>
> On Wed, Nov 11, 2026 at 10:32:09AM -0800, Chun-Tse Shao wrote:
> > When running `perf stat` with `-A` (--no-aggr) and `--metric-only` in
> > JSON output mode (`-j`), `perf stat` evaluates metric expressions
> > across all matching PMUs (including uncore PMUs like `uncore_iio_0`,
> > `uncore_iio_1`, etc.).
>
> What about other outputs like stdio and csv?
>
> Thanks,
> Namhyung

Hi Namhyung,

Sorry for the late reply. I would like to focus on JSON output first
which I am more familiar with. Will take a look csv and stdio later to
see what can be done.

To Ian, can you help me to review it?

Thanks,
CT

>
> >
> > However, `perf stat` previously formatted JSON output by printing only
> > "cpu" : "<id>" and grouping all metric values on a single line per CPU
> > without identifying which PMU instance evaluated each metric. As a
> > result, when an uncore event spans multiple PMU boxes, `perf stat`
> > printed repeated, ambiguous metric keys without PMU names.
> >
> > Fix this by:
> > 1. Including "pmu" : "<pmu_name>" in print_aggr_id_json in metric-only
> >    AGGR_NONE mode (-A) when evsel->pmu is a non-core hardware or hybrid
> >    PMU. Software and tool events don't belong to a hardware PMU instanc=
e
> >    and so are not labeled.
> > 2. Starting a new JSON metric line in AGGR_NONE mode (-A) whenever the
> >    PMU name changes, so that a line only has metrics from the PMU it is
> >    labeled with.
> > 3. Opening a metric line only for events that have a metric, as other
> >    events print nothing in metric-only mode. This avoids spurious lines
> >    like {"cpu" : "0", "pmu" : "tool"} for events like user_time, while
> >    metrics on tool events, like tma_info_system_time (duration_time),
> >    are still printed with the line prefix.
> > 4. Updating perf_json_output_lint.py to recognize the new "pmu" key in
> >    the JSON test suite.
> >
> > Before the fix:
> >   $ perf stat -M iio_bandwidth_read -a -A --metric-only -j -I 1000
> >   {"interval" : 1.001017947, "cpu" : "0", "MB/s  iio_bandwidth_read" : =
"0.0", "MB/s  iio_bandwidth_read" : "0.0", "MB/s  iio_bandwidth_read" : "22=
.5", "MB/s  iio_bandwidth_read" : "0.0", "MB/s  iio_bandwidth_read" : "0.2"=
, "MB/s  iio_bandwidth_read" : "0.0", "MB/s  iio_bandwidth_read" : "0.0", "=
MB/s  iio_bandwidth_read" : "0.0", "MB/s  iio_bandwidth_read" : "0.0", "MB/=
s  iio_bandwidth_read" : "0.0"}
> >
> > There is no way to determine which uncore device generated the metrics.
> >
> > After:
> >   $ perf stat -M iio_bandwidth_read -a -A --metric-only -j -I 1000
> >   {"interval" : 1.000314908, "cpu" : "0", "pmu" : "uncore_iio_0", "MB/s=
  iio_bandwidth_read" : "0.0"}
> >   {"interval" : 1.000314908, "cpu" : "0", "pmu" : "uncore_iio_1", "MB/s=
  iio_bandwidth_read" : "0.1"}
> >   {"interval" : 1.000314908, "cpu" : "0", "pmu" : "uncore_iio_11", "MB/=
s  iio_bandwidth_read" : "0.0"}
> >   ...
> >   {"interval" : 1.000314908, "cpu" : "56", "pmu" : "uncore_iio_0", "MB/=
s  iio_bandwidth_read" : "0.0"}
> >   {"interval" : 1.000314908, "cpu" : "56", "pmu" : "uncore_iio_1", "MB/=
s  iio_bandwidth_read" : "0.0"}
> >   {"interval" : 1.000314908, "cpu" : "56", "pmu" : "uncore_iio_11", "MB=
/s  iio_bandwidth_read" : "0.0"}
> >
> > Assisted-by: Gemini:gemini-3.1-pro-preview
> > Signed-off-by: Chun-Tse Shao <ctshao@google.com>
> > ---
> > v8:
> >   - Gate "pmu" output in print_aggr_id_json() on metric-only mode and
> >     skip software PMUs via perf_pmu__is_software(), keeping plain
> >     `perf stat -a -A -j` unchanged and avoiding splitting default
> >     metrics onto a separate "software" line. (Hang Zhengyang)
> >   - Rebase onto the latest perf-tools-next.
> > v7: lore.kernel.org/20261030192537.3079368-1-ctshao@google.com
> >   - Pass the evsel to print_metric_begin() explicitly from all callers
> >     instead of falling back to evlist__first(). (Ian)
> > v6: lore.kernel.org/20261027203115.2647914-1-ctshao@google.com
> >   - Open metric lines for events that have a metric instead of skipping
> >     tool events, so metrics on tool events (e.g. tma_info_system_time)
> >     keep the line prefix and are terminated properly. (Sashiko)
> >   - Split JSON lines only when the shown PMU name changes. Tool event
> >     metrics are no longer mislabeled with an uncore PMU name, and the
> >     STD and CSV output are no longer split.
> >   - Rebase onto the latest perf-tools-next.
> > v5: lore.kernel.org/20260811230518.3360-2-ctshao@google.com
> >   - Fix perf test "perf stat JSON output linter" failure.
> > v4: lore.kernel.org/20260804210659.112192-1-ctshao@google.com
> >   - Fix the line splitting issue, causing spurious empty {"pmu": "tool"=
}
> >     objects and order-dependent PMU mislabeling.
> > v3: lore.kernel.org/20260729170416.41904-1-ctshao@google.com
> >   - Add before the fix output.
> > v2: lore.kernel.org/20260715203055.2981363-1-ctshao@google.com
> >   - Fix print_metric_begin() initialization in print_no_aggr_metric()
> >     to ensure tool events always open lines cleanly.
> >
> >  .../tests/shell/lib/perf_json_output_lint.py  |  1 +
> >  tools/perf/util/stat-display.c                | 79 ++++++++++++++++---
> >  2 files changed, 68 insertions(+), 12 deletions(-)
> >
> > diff --git a/tools/perf/tests/shell/lib/perf_json_output_lint.py b/tool=
s/perf/tests/shell/lib/perf_json_output_lint.py
> > index 8cde22ac9d97..0a16cae92766 100644
> > --- a/tools/perf/tests/shell/lib/perf_json_output_lint.py
> > +++ b/tools/perf/tests/shell/lib/perf_json_output_lint.py
> > @@ -65,6 +65,7 @@ def check_json_output(expected_count):
> >        'metricgroup': lambda x: True,
> >        'node': lambda x: True,
> >        'pcnt-running': isfloat,
> > +      'pmu': lambda x: True,
> >        'socket': lambda x: True,
> >        'thread': lambda x: True,
> >        'unit': lambda x: True,
> > diff --git a/tools/perf/util/stat-display.c b/tools/perf/util/stat-disp=
lay.c
> > index b337cc23f413..6c9358b64b38 100644
> > --- a/tools/perf/util/stat-display.c
> > +++ b/tools/perf/util/stat-display.c
> > @@ -1,6 +1,7 @@
> >  #include <stdlib.h>
> >  #include <stdio.h>
> >  #include <inttypes.h>
> > +#include <string.h>
> >  #include <linux/string.h>
> >  #include <linux/time64.h>
> >  #include <math.h>
> > @@ -23,6 +24,7 @@
> >  #include "pmu.h"
> >  #include "pmus.h"
> >  #include "tool_pmu.h"
> > +#include "metricgroup.h"
> >
> >  #define CNTR_NOT_SUPPORTED   "<not supported>"
> >  #define CNTR_NOT_COUNTED     "<not counted>"
> > @@ -361,9 +363,34 @@ static void print_aggr_id_csv(struct perf_stat_con=
fig *config,
> >       }
> >  }
> >
> > +/*
> > + * In no-aggregation metric-only mode, JSON output includes the PMU na=
me of
> > + * non-core hardware and hybrid events so that metrics from different =
PMU
> > + * instances, like uncore_iio_0 and uncore_iio_1, can be told apart. S=
oftware
> > + * and tool events don't belong to a hardware PMU instance and so are =
not
> > + * labeled.
> > + */
> > +static const char *json_pmu_name(const struct evsel *evsel)
> > +{
> > +     if (!evsel || !evsel->pmu || perf_pmu__is_software(evsel->pmu))
> > +             return NULL;
> > +     if (evsel->pmu->is_core && !evsel__is_hybrid(evsel))
> > +             return NULL;
> > +     return evsel->pmu->name;
> > +}
> > +
> > +static bool json_pmu_name_changed(const char *name, const char *prev)
> > +{
> > +     if (!name || !prev)
> > +             return name !=3D prev;
> > +     return strcmp(name, prev) !=3D 0;
> > +}
> > +
> >  static void print_aggr_id_json(struct perf_stat_config *config, struct=
 outstate *os,
> >                              struct evsel *evsel, struct aggr_cpu_id id=
, int aggr_nr)
> >  {
> > +     const char *pmu_name;
> > +
> >       switch (config->aggr_mode) {
> >       case AGGR_CORE:
> >               json_out(os, "\"core\" : \"S%d-D%d-C%d\", \"counters\" : =
%d",
> > @@ -397,6 +424,11 @@ static void print_aggr_id_json(struct perf_stat_co=
nfig *config, struct outstate
> >                       json_out(os, "\"cpu\" : \"%d\"",
> >                               id.cpu.cpu);
> >               }
> > +             if (config->metric_only) {
> > +                     pmu_name =3D json_pmu_name(evsel);
> > +                     if (pmu_name)
> > +                             json_out(os, "\"pmu\" : \"%s\"", pmu_name=
);
> > +             }
> >               break;
> >       case AGGR_THREAD:
> >               json_out(os, "\"thread\" : \"%s-%d\"",
> > @@ -1010,13 +1042,16 @@ static void print_counter_aggrdata(struct perf_=
stat_config *config,
> >               fputc('\n', output);
> >  }
> >
> > +/*
> > + * Start a metric-only line. @evsel only provides the line prefix: the
> > + * aggregation id, the PMU name in JSON (see json_pmu_name()) and the =
cgroup.
> > + */
> >  static void print_metric_begin(struct perf_stat_config *config,
> > -                            struct evlist *evlist,
> > +                            struct evsel *evsel,
> >                              struct outstate *os, int aggr_idx)
> >  {
> >       struct perf_stat_aggr *aggr;
> >       struct aggr_cpu_id id;
> > -     struct evsel *evsel;
> >
> >       os->first =3D true;
> >       if (!config->metric_only)
> > @@ -1031,7 +1066,6 @@ static void print_metric_begin(struct perf_stat_c=
onfig *config,
> >               else
> >                       fprintf(config->output, "%s", os->timestamp);
> >       }
> > -     evsel =3D evlist__first(evlist);
> >       id =3D config->aggr_map->map[aggr_idx];
> >       aggr =3D &evsel->stats->aggr[aggr_idx];
> >       aggr_printout(config, os, evsel, id, aggr->nr);
> > @@ -1069,7 +1103,7 @@ static void print_aggr(struct perf_stat_config *c=
onfig,
> >        * Without each counter has its own line.
> >        */
> >       cpu_aggr_map__for_each_idx(aggr_idx, config->aggr_map) {
> > -             print_metric_begin(config, evlist, os, aggr_idx);
> > +             print_metric_begin(config, evlist__first(evlist), os, agg=
r_idx);
> >
> >               evlist__for_each_entry(evlist, counter) {
> >                       print_counter_aggrdata(config, counter, aggr_idx,=
 os);
> > @@ -1095,7 +1129,7 @@ static void print_aggr_cgroup(struct perf_stat_co=
nfig *config,
> >               os->cgrp =3D evsel->cgrp;
> >
> >               cpu_aggr_map__for_each_idx(aggr_idx, config->aggr_map) {
> > -                     print_metric_begin(config, evlist, os, aggr_idx);
> > +                     print_metric_begin(config, evsel, os, aggr_idx);
> >
> >                       evlist__for_each_entry(evlist, counter) {
> >                               if (counter->cgrp !=3D os->cgrp)
> > @@ -1131,7 +1165,8 @@ static void print_no_aggr_metric(struct perf_stat=
_config *config,
> >
> >       perf_cpu_map__for_each_cpu(cpu, all_idx, evlist__core(evlist)->us=
er_requested_cpus) {
> >               struct evsel *counter;
> > -             bool first =3D true;
> > +             const char *line_pmu =3D NULL;
> > +             bool line_open =3D false;
> >
> >               evlist__for_each_entry(evlist, counter) {
> >                       u64 ena, run, val;
> > @@ -1146,12 +1181,32 @@ static void print_no_aggr_metric(struct perf_st=
at_config *config,
> >                               if (config->aggr_map->map[aggr_idx].cpu.c=
pu =3D=3D cpu.cpu)
> >                                       break;
> >                       }
> > +                     if (aggr_idx >=3D config->aggr_map->nr)
> > +                             continue;
> >
> >                       os->evsel =3D counter;
> >                       os->id =3D aggr_cpu_id__cpu(cpu, /*data=3D*/NULL)=
;
> > -                     if (first) {
> > -                             print_metric_begin(config, evlist, os, ag=
gr_idx);
> > -                             first =3D false;
> > +
> > +                     /*
> > +                      * Only events with a metric print something in m=
etric-only
> > +                      * mode, so let the first of them open the line. =
For JSON,
> > +                      * start a new line when the PMU name changes so =
that all
> > +                      * metrics on a line share the same "cpu" and "pm=
u" prefix.
> > +                      */
> > +                     if (config->iostat_run ||
> > +                         metricgroup__lookup(evlist__metric_events(evl=
ist), counter, false)) {
> > +                             const char *pmu_name =3D json_pmu_name(co=
unter);
> > +
> > +                             if (line_open && config->json_output &&
> > +                                 json_pmu_name_changed(pmu_name, line_=
pmu)) {
> > +                                     print_metric_end(config, os);
> > +                                     line_open =3D false;
> > +                             }
> > +                             if (!line_open) {
> > +                                     print_metric_begin(config, counte=
r, os, aggr_idx);
> > +                                     line_pmu =3D pmu_name;
> > +                                     line_open =3D true;
> > +                             }
> >                       }
> >                       val =3D ps->aggr[aggr_idx].counts.val;
> >                       ena =3D ps->aggr[aggr_idx].counts.ena;
> > @@ -1160,7 +1215,7 @@ static void print_no_aggr_metric(struct perf_stat=
_config *config,
> >                       uval =3D val * counter->scale;
> >                       printout(config, os, uval, run, ena, 1.0, aggr_id=
x);
> >               }
> > -             if (!first)
> > +             if (line_open)
> >                       print_metric_end(config, os);
> >       }
> >  }
> > @@ -1523,7 +1578,7 @@ static void print_cgroup_counter(struct perf_stat=
_config *config, struct evlist
> >                               print_metric_end(config, os);
> >
> >                       os->cgrp =3D counter->cgrp;
> > -                     print_metric_begin(config, evlist, os, /*aggr_idx=
=3D*/0);
> > +                     print_metric_begin(config, counter, os, /*aggr_id=
x=3D*/0);
> >               }
> >
> >               print_counter(config, counter, os);
> > @@ -1573,7 +1628,7 @@ void evlist__print_counters(struct evlist *evlist=
, struct perf_stat_config *conf
> >               } else if (config->cgroup_list) {
> >                       print_cgroup_counter(config, evlist, &os);
> >               } else {
> > -                     print_metric_begin(config, evlist, &os, /*aggr_id=
x=3D*/0);
> > +                     print_metric_begin(config, evlist__first(evlist),=
 &os, /*aggr_idx=3D*/0);
> >                       evlist__for_each_entry(evlist, counter) {
> >                               print_counter(config, counter, &os);
> >                       }
> > --
> > 2.56.0.542.g3ef89b7020-goog
> >

Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798606302;
	b=1qWVglRhBM45OauWXmA2FvKdIxaPrDhfdQxabuXQxJ7yZiACPTaXv5hp4/pbS9XC/WC3
	 hiCJZbM1vdVvIMQzjyQ4Mjohv7Xe/Cybmu07l3QrBMwnpKQDPbAFEHZaoSJpKlMfeChHi
	 8H3HadDx2dkNQNc8Vt1GhXOeMs7eYvOt29fG/2JNs2ZRzyJj+HoWeR88V0cl0kUDeYaFc
	 8dob3nmD/PVCAx5jO3hmkOVbPUJUqYGqU3JWaz685hJwM7vwNHQQGpdCRTv35y9RMQ4wr
	 q/dL1L+7IA+1d37CFUV4ujhUiRT01C/+iute3VZVnkFHXF9tev5PPgCs0jQZNwPjxZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798606302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kOij2PNCwOnVLg7suVvHtLK9XnLc6AxpC8AkGx8cF3M=;
	b=yNypzSOxU9P6iQXF6zi1IKhDHBzx8yo8Z0Pu++s6AkWQDbdKGCPpRR4vP2Z1YmEOXt+F
	 soZvCUV0tWfAaaabvfepLYjGP4M9qNQvaSHjkF4gyDToGlsa7RLGNY9ZqLREB4L7KBDPD
	 AoaBCsLTfxSQAPVPvHot9oukdxBrB9ni52G8brf18QIut9cmLFwmCOwXwWVBWvG5lStll
	 2S39Ls7DK7M1CPbQjmCmBNbc/35Sp3Q/BhIpBbrMdeP1Ocx78G0sH61X3AcXER09PnE76
	 /Lu4fJRIK/dJhX2VVqiD/r5MbHtGPqKbRZ/JwEw2NYx++1RrSAACRczbWVzFWBj3rNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FgqmjQdb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 357A0606A31F
	for <linux-perf-users@vger.kernel.org>; Wed, 30 Dec 2026 04:51:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 357A0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FgqmjQdb
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a2a394335so9029513eec.1
        for <linux-perf-users@vger.kernel.org>; Tue, 29 Dec 2026 20:51:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798606301; cv=none;
        d=google.com; s=arc-20260327;
        b=syNFLT7vzROsttQvus1/tnAPh0VHIuyIU8huoqvF/MZ7b7zZeUR5wdBDQoQXzRKRn/
         ZtBAH/VgvU4yd+olVHzh9M7ESxXbwTuhF61E8CCBeGQ8R0ljkGd1oMkfge/Pt1clS09r
         1qp/0gyWi0qnlDaZxY4ykizR8wywQoCza+Dd598S0iT3WTKSubsoJBPEh0E0/Xa0VbzF
         hreubw/ZZxRtibrKOkrH3sN806Ibrn2baEOgAJUeR/QHjXxy4tY5P5fe8qm4cKy5FY20
         i9WnV5j4h6ujuYHr/YQ1aB1iiDmde+LAey95tLxymw5vH7PAf+V5w8qYinX2RQmWAYwb
         PLJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kOij2PNCwOnVLg7suVvHtLK9XnLc6AxpC8AkGx8cF3M=;
        fh=9PWMjjVQcFHRzeoSys1TjvZjptZQ6Mk8Vq4qCGMhPt4=;
        b=fLvGLZ9arapYESu51X2R0dDAuSBzCLRZKZY+RPpcI1KYblBl3lJb323PCr1FsLFhlt
         i4qdulGQ5ZKni6/3RpJPKRClsL7/uPVdtRiCQfGgpb0n8VGhjsLUErqYs8I9AMqNwMKf
         Reesf5Wz6sYh/BVnVUw95TBWBWpt3v9S1p9zRmT3Ml9NU2p1llmbtS9ZfjaMJHkrc7oR
         LVBWB6sslbUEvHvavepb4mjXDPw1NcD/xAVmNocR1Kmvl/WzDQAFEOjJ01qC0ue0cw3z
         VQfI0a7eaQlIteZJs7ybsQ9TFAw5gL/T+H9LaTN/kRa2mVCeWWuOrXVIqBBuz9BPkjrE
         Q/hg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798606301; x=1799211101; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kOij2PNCwOnVLg7suVvHtLK9XnLc6AxpC8AkGx8cF3M=;
        b=FgqmjQdbiQ1lMerGRu1SPnYxZ86KWokiOQCHNYP6HS7K3IKgEDxbsipXBmNGSNEeWm
         17cN+7NCfDc58bUt8i1SDzOm0zafg9IUkn28jbpT2rIbUovMeSmCl6QTptFd2BeYBsXm
         TitsH96qinD9WfigTJo+Afe2uY26lM/RY7Kq6qWduCAtkHnPNjlE4/Q3k8OacxucP5zZ
         r/1LqrpOd2LdCLK84JzYmyG8NC/kqZNkc+QJv4zGl0H9VkV7Z7UQ+Nb81mqfrKwKIMPt
         SxGThhvKJeZTv7RcxC0HeNvhmJv0ZlrlI+P4Shi+DGdMK0j6lsfTRBt+vwQGJSDshcU/
         9s/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798606301; x=1799211101;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kOij2PNCwOnVLg7suVvHtLK9XnLc6AxpC8AkGx8cF3M=;
        b=15pllhYmjMdGMBDfieIlXCIA9ykMEn/xKsd6BUA1noZaYzHoaquuk+prtMTYD0Afg/
         nLNkLKtqsS3YwZICMmN56p3c2T02b9n4XBzvdUQpHn5+zsCLiz6/idM3Rd1BbyOt/zPp
         dQ2aFJAa8Rme2qMKWYcc15jBxK9VtYXs5Y2KmhyoO+KclhuucCT9P/gHxvKAK73xdG8i
         euLkGLPOukBWtTecclUkw/w+A+4jqGaCyTkveVPXx7/iVQ+QtXdwPLe1ceI0uF+6PU+5
         yQeZldlE/8W4Xo4odLwoyWkYNCdJpHa8KLZrTbA09eeCLDaqYrHhBW7TyR7mI7iz4rAx
         0elQ==
X-Forwarded-Encrypted: i=1; AL+hErGIaAUqPRqX8eARPbWGjbYR2WW2fE7+XpuELn3mi+zO7LUdXEZDzotkttx4fuYa2FuBXE18dVuJr3Yr/5J8DS0z@vger.kernel.org
X-Gm-Message-State: AB4q+uGzVCkH/lDl8QAsyaW9qCBOdpgqb6rYEifzvJvJ49YUbzNUZ4gf
	7agwFU2Elm/yh2+BXcn2h7/O6t2hbLpiLU6tmQlpUCnlE37jQP6Hwp7TxPdLnl/ixfjst+spohw
	5kckyUhees9d7Mlj1mWq1vLa3iMJSAeDi61qHukdG
X-Gm-Gg: AZFdTZc69nzdR9B9OGeDWDZgfntcCq6Hdq/qB0xEA+CQzxsini2f/5CTzL7ug2l93xm
	k+tqLSWbtfG1kFaE5rb7/jmdCU7C6BPVPJhAGAmat6oluYrtn5yjAsCiyyXYwgF0QNbMhtFj9Eb
	un+Je8L+jTllRjL2P7gn3Kqzx842Epr7MgVuK4IL8N5GbaCMgpEydmXFbEuPemRujNtDkZP6KJW
	c90JgW9HSjKx1eVUakGc61Mti+daKoUgY3yY1ptaqB4s4Q+5zz8MHhPkmox65/KBtKYX7UFJSw0
	P3+HXt7JOszbtwA8O2Q0kSKIgoZwB5+cVWJWtbsSZXHLfFxoSZL/BwSlymXxOi6eIZWmh88WwPD
	9ZNifH9HbFY8H0b/APg/MGwjB+zoQI+DlCrwAs7JgFISmvH8BSmLjmadw
X-Received: by 2002:a05:7300:434b:b0:383:1bfc:f1c0 with SMTP id
 5a478bee46e88-38b277f529amr36236218eec.32.1798606300433; Tue, 29 Dec 2026
 20:51:40 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260716043223.388233-1-irogers@google.com> <20260716070303.507066-1-irogers@google.com>
 <allf2kCJcc72HTRo@google.com> <CAP-5=fXwNMcowMfoikd_m=njNkn2H9rmY-kVK5K5dnpORC0F5w@mail.gmail.com>
In-Reply-To: <CAP-5=fXwNMcowMfoikd_m=njNkn2H9rmY-kVK5K5dnpORC0F5w@mail.gmail.com>
From: Chun-Tse Shao <ctshao@google.com>
Date: Tue, 29 Dec 2026 20:51:03 -0800
X-Gm-Features: Aa3M54pTjqIxSf5iYmR0_kcWPBoD_s-g03vlAMMUXYC-kxMCjQcqPj_y_0Hmd04
Message-ID: <CAJpZYjVFqkf6rpzsKK=m4eCq9xfAae+Luk=CZcnyu=Acd=Hd_w@mail.gmail.com>
Subject: Re: [PATCH v4 00/14] perf stat: Decouple and modularize display formatting
To: Ian Rogers <irogers@google.com>
Cc: Namhyung Kim <namhyung@kernel.org>, acme@kernel.org, adrian.hunter@intel.com, 
	james.clark@linaro.org, jolsa@kernel.org, linux-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, mingo@redhat.com, peterz@infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ian,

Checking in on the status of this patchset. Are you still planning to
move forward with it? I have an idea to redesign `perf stat
--metric-only` for readability, and I think my change should sit on
top of this series since it fundamentally decouples the formatting.

If this is currently on your backlog, I'm happy to pick it up and help
get it landed. Let me know what you think. Thanks!

-CT

On Thu, Jul 16, 2026 at 5:23=E2=80=AFPM Ian Rogers <irogers@google.com> wro=
te:
>
> On Thu, Jul 16, 2026 at 3:49=E2=80=AFPM Namhyung Kim <namhyung@kernel.org=
> wrote:
> >
> > On Thu, Jul 16, 2026 at 12:02:49AM -0700, Ian Rogers wrote:
> > > This patch set decouples and modularizes `perf stat` metric and event
> > > counter display processing into a unified traversal engine supporting
> > > pluggable, format-specific callbacks for standard (STD), CSV, and JSO=
N
> > > outputs via the new `--new` flag.
> >
> > Thanks for working on this!
> >
> > I'm not sure the goal is to produce the exactly same output or not.
> > If so, we need to verify that by comparing outputs before and after.
> > Probably you can use perf stat record and report.
> >
> > If not, please show the output here.
> >
> > Actually I cannot say I like the name of the flag, but it's ok if we
> > want to keep it for a short period time and eventually get rid of it.
>
> I don't like the flag name either :-) I wanted the output generated
> with `--new` to pass all the existing perf stat tests, which requires
> the output to be as close as possible. Only the json output changes
> things as the order of results matters less with json. The csv and std
> printing buffer events and metrics to make sure the output matches
> without relying on a particular printing an event, then printing a
> metric, etc. order from the caller. My hope in doing things this way
> was that we could land `--new`, another patch can make it the default,
> another patch series can delete the old code and another patch can
> remove the flag. Once we are happy with the --new version of the code
> we can change what CSV and std output looks like without worrying
> about the existing stat output code, etc.
>
> Thanks,
> Ian
>
> > Thanks,
> > Namhyung
> >
> > >
> > > Changes in v4:
> > > - Squash all multi-metric column padding, zero-skip logic, and format=
ting
> > >   fixes directly into their introducing commits for a perfectly bisec=
table,
> > >   pristine Git history.
> > > - Avoid newlines before signed-off-by, assisted-by, and acked-by tags=
,
> > >   organizing all contributor tags into a single, contiguous block for=
 strict
> > >   checkpatch and LKML compliance.
> > > - Introduce strict, grid-based column padding to perfectly align mult=
i-metric
> > >   events (e.g. TopdownL1) across both standard and metric-only CSV ro=
ws, guaranteeing
> > >   perfect 6-comma and 7-comma parsing compliance by external DataFram=
e engines.
> > > - Refactor the PMU and hybrid metric event printer to propagate ident=
ical zero-counter
> > >   skipping semantics in alignment with the legacy abs_printout path.
> > > - Re-run all STD, JSON, and CSV linter test suites to achieve 100% pa=
ssing status.
> > >
> > > Ian Rogers (14):
> > >   perf stat: Introduce core generic print traversal engine and header
> > >     stubs
> > >   perf stat: Implement standard console (STD) formatting callbacks
> > >   perf stat: Extend STD output linter to test basic New API checks
> > >   perf stat: Extend STD output linter to test core aggregation checks
> > >   perf stat: Extend STD output linter to test advanced PMU checks
> > >   perf stat: Extend STD output linter to test metric-only checks
> > >   perf stat: Implement CSV formatting callbacks
> > >   perf stat: Extend CSV output linter to test core aggregation checks
> > >   perf stat: Extend CSV output linter to test advanced PMU and
> > >     metric-only checks
> > >   perf stat: Implement streaming JSON formatting callbacks
> > >   perf stat: Extend JSON output linter to test core aggregation check=
s
> > >   perf stat: Extend JSON output linter to test advanced PMU and
> > >     metric-only checks
> > >   perf stat: Add --new support to PMU metrics Python validator
> > >   perf stat: Extend PMU metrics value linter to validate --new output=
s
> > >
> > >  tools/perf/builtin-stat.c                     |  96 +-
> > >  .../tests/shell/lib/perf_metric_validation.py |  12 +-
> > >  tools/perf/tests/shell/stat+csv_output.sh     |  19 +
> > >  tools/perf/tests/shell/stat+json_output.sh    |  74 +-
> > >  tools/perf/tests/shell/stat+std_output.sh     |  18 +
> > >  tools/perf/tests/shell/stat_metrics_values.sh |  22 +-
> > >  tools/perf/util/Build                         |   4 +
> > >  tools/perf/util/stat-display.c                |  12 +-
> > >  tools/perf/util/stat-print-csv.c              | 677 ++++++++++++++
> > >  tools/perf/util/stat-print-json.c             | 339 +++++++
> > >  tools/perf/util/stat-print-std.c              | 854 ++++++++++++++++=
++
> > >  tools/perf/util/stat-print.c                  | 500 ++++++++++
> > >  tools/perf/util/stat-print.h                  | 137 +++
> > >  tools/perf/util/stat.h                        |   6 +
> > >  14 files changed, 2688 insertions(+), 82 deletions(-)
> > >  create mode 100644 tools/perf/util/stat-print-csv.c
> > >  create mode 100644 tools/perf/util/stat-print-json.c
> > >  create mode 100644 tools/perf/util/stat-print-std.c
> > >  create mode 100644 tools/perf/util/stat-print.c
> > >  create mode 100644 tools/perf/util/stat-print.h
> > >
> > > --
> > > 2.55.0.141.g00534a21ce-goog
> > >
